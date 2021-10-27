From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdlib: 1.7.0 -> 1.7.8
Date: Wed, 27 Oct 2021 19:06:58 +0000
Message-ID: <143176.rc737765782@nixpkgs.nixlore.dev>
In-Reply-To: <143176.patch.671670133fe4@nixpkgs.nixlore.dev>
References: <143176@nixpkgs.nixlore.dev> <143176.patch.671670133fe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143176#discussion_r737765782
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tdlib/default.nix b/pkgs/development/libraries/tdlib/default.nix
> @@ -1,16 +1,16 @@
> [...]
>    pname = "tdlib";
>  
>    src = fetchFromGitHub {
>      owner = "tdlib";
>      repo = "td";
>  
> -    rev = "v${version}";
> +    rev = "a68d8e77efb03896f3a04fc316c47136b0bab7df";

```suggestion
    # https://github.com/tdlib/td/issues/1718
    rev = "a7dcbe8c18938c67d35dee6da7782851e3b5ec4b";
```
