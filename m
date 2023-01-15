From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] megam: add darwin support
Date: Sun, 15 Jan 2023 01:50:34 +0000
Message-ID: <209898.rc1070475994@nixpkgs.nixlore.dev>
In-Reply-To: <209898.patch.a434d9ba82de@nixpkgs.nixlore.dev>
References: <209898@nixpkgs.nixlore.dev> <209898.patch.a434d9ba82de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209898#discussion_r1070475994
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/megam/default.nix b/pkgs/applications/science/misc/megam/default.nix
> @@ -42,6 +47,6 @@ stdenv.mkDerivation {
>      license = "non-commercial";
>  
>      maintainers = [ ];
> -    platforms = lib.platforms.gnu ++ lib.platforms.linux;  # arbitrary choice
> +    platforms = lib.platforms.unix; # arbitrary choice

```suggestion
    platforms = lib.platforms.unix;
```
