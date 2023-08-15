From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcanlock: init at 3.3.0; inn: init at 2.7.1
Date: Tue, 15 Aug 2023 21:09:53 +0000
Message-ID: <248320.rc1295118981@nixpkgs.nixlore.dev>
In-Reply-To: <248320.patch.13051a758880@nixpkgs.nixlore.dev>
References: <248320@nixpkgs.nixlore.dev> <248320.patch.13051a758880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248320#discussion_r1295118981
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcanlock/default.nix b/pkgs/development/libraries/libcanlock/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    flex
> +  ];
> +
> +  buildInputs = [ ];
> +
> +  meta = {
> +    description =
> +      " A standalone RFC 8315 Netnews Cancel-Lock implementation for Unix";

```suggestion
      "A standalone RFC 8315 Netnews Cancel-Lock implementation for Unix";
```
