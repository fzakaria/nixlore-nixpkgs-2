From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 18:26:51 +0000
Message-ID: <241741.rc1254784438@nixpkgs.nixlore.dev>
In-Reply-To: <241741.rc1254754494@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.rc1254754494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1254784438
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.10.nix b/pkgs/development/compilers/zig/0.10.nix
> @@ -6,83 +6,91 @@
> [...]
> +          "General-purpose programming language and toolchain for maintaining robust, optimal, and reusable software";
> +        license = licenses.mit;
> +        maintainers = with maintainers; [ aiotter andrewrk AndersonTorres ];
> +        platforms = platforms.unix;
> +      };
> +    };
> +in
> +self // {

Done
