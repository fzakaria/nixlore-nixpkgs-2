From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Tue, 02 Jan 2024 19:32:33 +0000
Message-ID: <257733.rc1439753517@nixpkgs.nixlore.dev>
In-Reply-To: <257733.rc1439077123@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.rc1439077123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1439753517
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tachidesk-server.md b/nixos/modules/services/web-apps/tachidesk-server.md
> @@ -0,0 +1,105 @@
> [...]
> +        password = "password";
> +      };
> +    };
> +  };
> +}
> +```
> +
> +Beware, the password will be written in clear in your nix store.

Indeed, and I changed the `password` option that does not exist anymore for `passwordFile`.
