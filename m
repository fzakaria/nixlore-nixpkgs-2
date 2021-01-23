From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icr: 0.8.0 -> unstable-2020-10-05
Date: Sat, 23 Jan 2021 21:50:24 +0000
Message-ID: <110436.rc563203803@nixpkgs.nixlore.dev>
In-Reply-To: <110436.patch.93b4a986446a@nixpkgs.nixlore.dev>
References: <110436@nixpkgs.nixlore.dev> <110436.patch.93b4a986446a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110436#discussion_r563203803
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/icr/default.nix b/pkgs/development/tools/icr/default.nix
> @@ -1,15 +1,26 @@
> [...]
>    pname = "icr";
> -  version = "0.8.0";
> +  version = "0.8.0.20201006";
>  
>    src = fetchFromGitHub {
>      owner = "crystal-community";
>      repo = pname;
>      rev = "v${version}";

```suggestion
    rev = "8c57cd7c1fdf8088cb05c1587bd6c40d244a8a80";
```
This is what you had in mind, there's no `v0.8.0.20201006` tag, see: https://github.com/crystal-community/icr/tags
