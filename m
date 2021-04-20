From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lychee: 0.5.0 -> 0.7.0
Date: Tue, 20 Apr 2021 16:50:44 +0000
Message-ID: <119902.rc616868636@nixpkgs.nixlore.dev>
In-Reply-To: <119902.patch.7d6fb7ec3bdb@nixpkgs.nixlore.dev>
References: <119902@nixpkgs.nixlore.dev> <119902.patch.7d6fb7ec3bdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119902#discussion_r616868636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/lychee/default.nix b/pkgs/tools/networking/lychee/default.nix
> @@ -7,16 +7,16 @@
> [...]
> +  version = "0.7.0";
>  
>    src = fetchFromGitHub {
>      owner = "lycheeverse";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "03dsp0384mwr51dkqfl25xba0m17sppabiz7slhxcig89b0ksykm";
> +    rev = "f7f9485be0dc9435cee302cc49bb7f8a705fdff8";

```suggestion
    rev = "v${version}";
```
