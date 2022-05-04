From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{nbclient: 0.5.11 -> 0.6.2, nbconvert: 6.4.2 -> 6.5.0, bleach: 4.1.0 -> 5.0.0}
Date: Wed, 04 May 2022 17:29:58 +0000
Message-ID: <168473.rc865096618@nixpkgs.nixlore.dev>
In-Reply-To: <168473.patch.0c90ed17cedc@nixpkgs.nixlore.dev>
References: <168473@nixpkgs.nixlore.dev> <168473.patch.0c90ed17cedc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168473#discussion_r865096618
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bleach/default.nix b/pkgs/development/python-modules/bleach/default.nix
> @@ -11,12 +11,12 @@
> [...]
> -  version = "4.1.0";
> +  version = "5.0.0";
>    disabled = pythonOlder "3.6";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "sha256-CQDYs366YagC7kCsAGH4wrXe4pwZJ90dIz4HXr9acdo=";
> +    sha256 = "sha256-xtbMBUvcnIO0i4CD4jbl8A8jhChmbSzi4IPqpf1WhWU=";

```suggestion
    hash = "sha256-xtbMBUvcnIO0i4CD4jbl8A8jhChmbSzi4IPqpf1WhWU=";
```

Using SRI hashes and the `hash` argument is preferred these days as it is more future-proof.
