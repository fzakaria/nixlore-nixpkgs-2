From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diskonaut: init at 0.3.0
Date: Thu, 25 Jun 2020 13:33:40 +0000
Message-ID: <91460.rc445561288@nixpkgs.nixlore.dev>
In-Reply-To: <91460.patch.2dad77e05c5e@nixpkgs.nixlore.dev>
References: <91460@nixpkgs.nixlore.dev> <91460.patch.2dad77e05c5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91460#discussion_r445561288
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diskonaut/default.nix b/pkgs/tools/misc/diskonaut/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "diskonaut";
> +  version = "1.15.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "imsnif";
> +    repo = "diskonaut";
> +    rev = "f716f629c0a2c5e9c20e5e81c6ba260b357c9ed3";
> +    sha256 = "0r2f3rljq82c8vzmg9anwxiz3bbsn1n4g9vmnda4hg9kxg96v26a";

```suggestion
    rev = version;
    sha256 = "0vnmch2cac0j9b44vlcpqnayqhfdfdwvfa01bn7lwcyrcln5cd0z";
```
