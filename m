From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doctest: 2.4.7 -> 2.4.8
Date: Tue, 03 May 2022 15:12:15 +0000
Message-ID: <164599.rc863887367@nixpkgs.nixlore.dev>
In-Reply-To: <164599.patch.fd9d9347b72a@nixpkgs.nixlore.dev>
References: <164599@nixpkgs.nixlore.dev> <164599.patch.fd9d9347b72a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164599#discussion_r863887367
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/doctest/default.nix b/pkgs/development/libraries/doctest/default.nix
> @@ -2,19 +2,19 @@
> [...]
> -  version = "2.4.7";
> +  version = "2.4.8";
>  
>    src = fetchFromGitHub {
> -    owner = "onqtam";
> +    owner = "doctest";
>      repo = "doctest";
>      rev = version;

```suggestion
    rev = "v${version}";
```
