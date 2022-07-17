From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: 2.3.3 -> 2.4.1
Date: Sun, 17 Jul 2022 17:49:40 +0000
Message-ID: <181821.rc922874983@nixpkgs.nixlore.dev>
In-Reply-To: <181821.patch.131c23a18089@nixpkgs.nixlore.dev>
References: <181821@nixpkgs.nixlore.dev> <181821.patch.131c23a18089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181821#discussion_r922874983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boxfort/default.nix b/pkgs/development/libraries/boxfort/default.nix
> @@ -1,14 +1,14 @@
> [...]
>    pname = "boxfort";
>  
>    src = fetchFromGitHub {
>      owner = "Snaipe";
>      repo = "BoxFort";
> -    rev = "356f047db08b7344ea7980576b705e65b9fc8772";
> -    sha256 = "1p0llz7n0p5gzpvqszmra9p88vnr0j88sp5ixhgbfz89bswg62ss";
> +    rev = "a26074c5cc900fabc85424253f0f64e3b9c661c3";

```suggestion
    rev = "v${version}";
```
