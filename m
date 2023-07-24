From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Mon, 24 Jul 2023 19:29:21 +0000
Message-ID: <238378.rc1272665958@nixpkgs.nixlore.dev>
In-Reply-To: <238378.rc1272415646@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.rc1272415646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1272665958
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/omorfi/default.nix b/pkgs/development/libraries/omorfi/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Analysis for Finnish text";
> +    homepage = "https://github.com/flammie/omorfi";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ lurkki ];
> +    # Ofborg build error

```sh
omorfi> checking python module: libhfst... no
omorfi> configure: error: failed to find required module libhfst
```
Looks like it should be easy to fix. I'll try to investigate...
