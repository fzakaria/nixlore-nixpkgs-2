From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macvim: 8.2.3455 -> 178
Date: Tue, 25 Jun 2024 22:32:55 +0000
Message-ID: <260094.rc1653652256@nixpkgs.nixlore.dev>
In-Reply-To: <260094.patch.5c5dd69859a8@nixpkgs.nixlore.dev>
References: <260094@nixpkgs.nixlore.dev> <260094.patch.5c5dd69859a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260094#discussion_r1653652256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
> @@ -29,13 +37,13 @@ in
>  stdenv.mkDerivation {
>    pname = "macvim";
>  
> -  version = "8.2.3455";
> +  version = "r178";

```suggestion
  version = "178";
```
