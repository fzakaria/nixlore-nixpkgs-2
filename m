From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: 2022.10.14.1 -> 2022.11.14
Date: Tue, 22 Nov 2022 20:06:02 +0000
Message-ID: <202265.rc1029771974@nixpkgs.nixlore.dev>
In-Reply-To: <202265.patch.0e598024620a@nixpkgs.nixlore.dev>
References: <202265@nixpkgs.nixlore.dev> <202265.patch.0e598024620a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202265#discussion_r1029771974
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -19,50 +19,27 @@
> [...]
> -  pname = "bottles";
> -  version = "2022.10.14.1";
> +  pname = "bottles-unwrapped";
> +  version = "2022.11.14";
>  
>    src = fetchFromGitHub {
>      owner = "bottlesdevs";
>      repo = pname;

```suggestion
    repo = "bottles";
```
