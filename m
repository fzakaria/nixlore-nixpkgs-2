From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: Allow running multiple netbird networks in parallel
Date: Sat, 05 Aug 2023 11:41:20 +0000
Message-ID: <246055.c1666480956@nixpkgs.nixlore.dev>
In-Reply-To: <246055@nixpkgs.nixlore.dev>
References: <246055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246055#issuecomment-1666480956
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the use-case for these new options? I don't really see the point of changing `NB_LOG_FILE`, `NB_CONFIG` or `interfaceName`, and the important stuff still [can't be declaratively configured](https://github.com/netbirdio/netbird/issues/430). Also the `interfaceName` option won't actually change the network interface used by netbird.
