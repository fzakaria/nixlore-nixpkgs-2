From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subfinder: 2.6.2 -> 2.6.3
Date: Tue, 12 Sep 2023 13:20:23 +0000
Message-ID: <254717.rc1323034950@nixpkgs.nixlore.dev>
In-Reply-To: <254717.patch.ea47befc874f@nixpkgs.nixlore.dev>
References: <254717@nixpkgs.nixlore.dev> <254717.patch.ea47befc874f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254717#discussion_r1323034950
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/subfinder/default.nix b/pkgs/tools/networking/subfinder/default.nix
> @@ -5,16 +5,16 @@
> [...]
> +  version = "2.6.3";
>  
>    src = fetchFromGitHub {
>      owner = "projectdiscovery";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-KyceWyVIgIPx4zw7pUCY2IC9PfbSYzwoDEbw80VhI+s=";
> +    sha256 = "sha256-X1Ow11ECwu2a/VzimrKGRJKCnZWL8KJ5Gii+pjP5b9E=";

```suggestion
    hash = "sha256-X1Ow11ECwu2a/VzimrKGRJKCnZWL8KJ5Gii+pjP5b9E=";
```
