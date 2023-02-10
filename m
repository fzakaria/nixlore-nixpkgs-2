From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papeer: init at 0.7.0
Date: Fri, 10 Feb 2023 18:55:34 +0000
Message-ID: <212803.rc1103119117@nixpkgs.nixlore.dev>
In-Reply-To: <212803.patch.326d46904974@nixpkgs.nixlore.dev>
References: <212803@nixpkgs.nixlore.dev> <212803.patch.326d46904974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212803#discussion_r1103119117
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/papeer/default.nix b/pkgs/tools/text/papeer/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  vendorHash = "sha256-M9fe0hHC/u4b36V7Ux/Z/hBgZjYS0Ve50ftPLT4CiAg=";
> +
> +  doCheck = false; # uses network
> +
> +  meta = {
> +    description = "Convert websites into ebooks and markdown";
> +    homepage = "https://papeer.tech/";

```suggestion
    homepage = "https://papeer.tech/";
    license = lib.licenses.gpl3Plus;
```


https://github.com/lapwat/papeer/issues/8
