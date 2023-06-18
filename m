From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blueprint-compiler: 0.6.0 -> 0.8.1
Date: Sun, 18 Jun 2023 15:27:30 +0000
Message-ID: <238303.rc1233325990@nixpkgs.nixlore.dev>
In-Reply-To: <238303.patch.74d8cf6138d4@nixpkgs.nixlore.dev>
References: <238303@nixpkgs.nixlore.dev> <238303.patch.74d8cf6138d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238303#discussion_r1233325990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
> @@ -1,23 +1,31 @@
> [...]
>  
>    src = fetchFromGitLab {
>      domain = "gitlab.gnome.org";
>      owner = "jwestman";
> -    repo = "blueprint-compiler";
> -    rev = "v${finalAttrs.version}";
> -    hash = "sha256-L6EGterkZ8EB6xSnJDZ3IMuOumpTpEGnU74X3UgC7k0=";
> +    repo = pname;

```suggestion
    repo = "blueprint-compiler";
```
