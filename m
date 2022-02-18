From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comixcursors: init at 0.9.2
Date: Fri, 18 Feb 2022 16:35:26 +0000
Message-ID: <160069.rc810161119@nixpkgs.nixlore.dev>
In-Reply-To: <160069.patch.c2ea196a53f8@nixpkgs.nixlore.dev>
References: <160069@nixpkgs.nixlore.dev> <160069.patch.c2ea196a53f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160069#discussion_r810161119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/comixcursors/default.nix b/pkgs/data/icons/comixcursors/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +    map variantName product;
> +in
> +stdenv.mkDerivation rec {
> +  pname = "comixcursors";
> +  version = "0.9.2";
> +
> +  src = fetchFromGitLab {
> +    inherit owner repo;

```suggestion
    owner = "limitland";
    repo = "comixcursors";
```
