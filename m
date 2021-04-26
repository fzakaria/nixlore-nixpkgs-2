From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pangolin: 2017-08-02 -> 0.6
Date: Mon, 26 Apr 2021 12:34:50 +0000
Message-ID: <120735.rc620253261@nixpkgs.nixlore.dev>
In-Reply-To: <120735.patch.6396b6b49a77@nixpkgs.nixlore.dev>
References: <120735@nixpkgs.nixlore.dev> <120735.patch.6396b6b49a77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120735#discussion_r620253261
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pangolin/default.nix b/pkgs/development/libraries/pangolin/default.nix
> @@ -1,18 +1,18 @@
> [...]
> +  version = "v0.6";
>  
>    src = fetchFromGitHub {
>      owner = "stevenlovegrove";
>      repo = "Pangolin";
> -    rev = "f05a8cdc4f0e32cc1664a430f1f85e60e233c407";
> -    sha256 = "0pfbaarlsw7f7cmsppm7m13nz0k530wwwyczy2l9k448p3v7x9j0";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
