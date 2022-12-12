From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox*: 107.0.1 -> 108.0; firefox-esr-unwrapped: 102.5.0esr -> 102.6.0esr
Date: Mon, 12 Dec 2022 17:04:02 +0000
Message-ID: <205798.rc1046108140@nixpkgs.nixlore.dev>
In-Reply-To: <205798.patch.7673d5110f3f@nixpkgs.nixlore.dev>
References: <205798@nixpkgs.nixlore.dev> <205798.patch.7673d5110f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205798#discussion_r1046108140
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -235,6 +235,7 @@ buildStdenv.mkDerivation ({
>    postPatch = ''
>      rm -rf obj-x86_64-pc-linux-gnu
>      patchShebangs mach
> +    patchShebangs build

`patcheSheBangs` accepts multiple arguments.
