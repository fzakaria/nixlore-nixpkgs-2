From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312: init at 3.12.0a2
Date: Mon, 28 Nov 2022 23:05:58 +0000
Message-ID: <203468.rc1034140011@nixpkgs.nixlore.dev>
In-Reply-To: <203468.r1196646684@nixpkgs.nixlore.dev>
References: <203468@nixpkgs.nixlore.dev> <203468.r1196646684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203468#discussion_r1034140011
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sniffio/default.nix b/pkgs/development/python-modules/sniffio/default.nix
> @@ -1,27 +1,22 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "sha256-5gMFxeXTFPU4klm38iqqM9j33uSXYxGSNK83VcVbkQE=";
> +    hash = "sha256-5gMFxeXTFPU4klm38iqqM9j33uSXYxGSNK83VcVbkQE=";
>    };
>  
>    disabled = !isPy3k;

Nitpick: can update this to `pythonOlder "3.7"`
