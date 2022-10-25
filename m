From: "BurNiinTRee" <BurNiinTRee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud fails code integrity check
Date: Tue, 25 Oct 2022 13:08:39 +0000
Message-ID: <192400.c1290526132@nixpkgs.nixlore.dev>
In-Reply-To: <192400@nixpkgs.nixlore.dev>
References: <192400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192400#issuecomment-1290526132
X-GitHub-Login: BurNiinTRee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [Nextcloud docs](https://docs.nextcloud.com/server/24/admin_manual/issues/code_signing.html#not-open-source-anymore) suggest that custom distributions set the release version branch to something other than "stable" (maybe "stable-nix" or something in our case). IIUC this still just disables the checks as well.
