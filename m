From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: Allow running multiple netbird networks in parallel
Date: Sat, 05 Aug 2023 12:46:53 +0000
Message-ID: <246055.c1666496768@nixpkgs.nixlore.dev>
In-Reply-To: <246055@nixpkgs.nixlore.dev>
References: <246055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246055#issuecomment-1666496768
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the use-case for these new options? I don't really see the point of changing `NB_LOG_FILE`, `NB_CONFIG` or `interfaceName`, and the important stuff still [can't be declaratively configured](https://github.com/netbirdio/netbird/issues/430). Also the `interfaceName` option won't actually change the network interface used by netbird.

Well I was under the impression with https://github.com/netbirdio/netbird/blob/main/client/cmd/root.go#L139 that it was possible to set a custom address for the management server and the admin endpoint. I agree that it isn't usefull to change `NB_CONFIG` and `NB_LOG_FILE`, but as I would set `NB_ADMIN_URL` for example in settings I thought it was logical to also set them here.
Hmmm, I'll delete the stuff about the interface then.
