From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mdbook-admonish: 1.7.0 -> 1.8.0
Date: Thu, 29 Dec 2022 01:33:09 +0000
Message-ID: <205113.rc1058681761@nixpkgs.nixlore.dev>
In-Reply-To: <205113.patch.955bbec005a9@nixpkgs.nixlore.dev>
References: <205113@nixpkgs.nixlore.dev> <205113.patch.955bbec005a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205113#discussion_r1058681761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-admonish/default.nix b/pkgs/tools/text/mdbook-admonish/default.nix
> @@ -2,32 +2,23 @@
> [...]
>      rev = "v${version}";
> -    hash = "sha256-AGOq05NevkRU8qHsJIWd2WfZ4i7w/wexf6c0fUAaoLg=";
> +    hash = "sha256-jo5kR1fzSRQq8fvblJaK3IEHfxeN7h0ZdT6vvPBXTXM=";
>    };
>  
> -  cargoPatches = [
> -    # https://github.com/tommilligan/mdbook-admonish/pull/33
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
