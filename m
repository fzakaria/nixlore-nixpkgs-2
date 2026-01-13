From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Jan 2026 16:53:29 +0000
Message-ID: <216245.rc2687262914@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc2680086428@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc2680086428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2687262914
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/howdy/default.nix b/nixos/modules/services/security/howdy/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +          `services.linux-enable-ir-emitter` for enabling the IR emitter support.
> +
> +          ::: {.caution}
> +          Howdy is not a safe alternative to unlocking with your password. It
> +          can be fooled using a well-printed photo.
> +
> +          Do **not** use it as the sole authentication method for your system.
> +          :::

BTW @fufexan this comment seems still unresolved. TBH I've never dealt with pam in NixOS so I'm not sure how to help.
