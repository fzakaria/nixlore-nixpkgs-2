From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evdi: unstable-20221013 -> 1.13.1
Date: Tue, 27 Jun 2023 16:24:51 +0000
Message-ID: <239883.rc1244026370@nixpkgs.nixlore.dev>
In-Reply-To: <239883.patch.5339931f835b@nixpkgs.nixlore.dev>
References: <239883@nixpkgs.nixlore.dev> <239883.patch.5339931f835b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239883#discussion_r1244026370
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
> @@ -1,21 +1,25 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "DisplayLink";
>      repo = pname;
> -    rev = "bdc258b25df4d00f222fde0e3c5003bf88ef17b5";
> -    hash = "sha256-mt+vEp9FFf7smmE2PzuH/3EYl7h89RBN1zTVvv2qJ/o=";
> +    rev = "v${version}";
> +    sha256 = "sha256-Or4hhnFOtC8vmB4kFUHbFHn2wg/NsUMY3d2Tiea6YbY=";

```suggestion
    hash = "sha256-Or4hhnFOtC8vmB4kFUHbFHn2wg/NsUMY3d2Tiea6YbY=";
```
