From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Pantheon updates 2021-09-22
Date: Thu, 23 Sep 2021 13:29:41 +0000
Message-ID: <139057.rc714798650@nixpkgs.nixlore.dev>
In-Reply-To: <139057.patch.ab0b955aa9f2@nixpkgs.nixlore.dev>
References: <139057@nixpkgs.nixlore.dev> <139057.patch.ab0b955aa9f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139057#discussion_r714798650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix b/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix
> @@ -89,12 +89,6 @@ stdenv.mkDerivation rec {
>    ];
>  
>    patches = [
> -    # Upstream code not respecting our localedir
> -    # https://github.com/elementary/greeter/pull/545
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
