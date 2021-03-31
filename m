From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sslscan: 1.11.13 -> 2.0.9
Date: Wed, 31 Mar 2021 10:12:46 +0000
Message-ID: <118130.rc604770944@nixpkgs.nixlore.dev>
In-Reply-To: <118130.patch.c847700ca782@nixpkgs.nixlore.dev>
References: <118130@nixpkgs.nixlore.dev> <118130.patch.c847700ca782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118130#discussion_r604770944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sslscan/default.nix b/pkgs/tools/security/sslscan/default.nix
> @@ -1,14 +1,18 @@
> [...]
> +  version = "2.0.9";
>  
>    src = fetchFromGitHub {
>      owner = "rbsec";
>      repo = "sslscan";
> -    rev = "${version}-rbsec";
> -    sha256 = "0sa8iw91wi3515lw761j84wagab1x9rxr0mn8m08qj300z2044yk";
> +    rev = "${version}";

```suggestion
    rev = version;
```
