From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_elmerfem:_9.0_=E2=86=92_unstable-2022-08-30?=
Date: Wed, 31 Aug 2022 01:15:04 +0000
Message-ID: <189014.rc959055529@nixpkgs.nixlore.dev>
In-Reply-To: <189014.patch.004d22dc80f5@nixpkgs.nixlore.dev>
References: <189014@nixpkgs.nixlore.dev> <189014.patch.004d22dc80f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189014#discussion_r959055529
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/elmerfem/default.nix b/pkgs/applications/science/physics/elmerfem/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "unstable-2022-08-30";
>  
>    src = fetchFromGitHub {
>      owner = "elmercsc";
>      repo = "elmerfem";
> -    rev = "release-${version}";
> -    sha256 = "VK7jvu4s5d7k0c39XqY9dEzg/vXtX5Yr/09VcuZVQ9A=";
> +    rev = "3eafebb";

```suggestion
    rev = "3eafebb4a0287c435376207e15003bf32ffb11e3";
```
