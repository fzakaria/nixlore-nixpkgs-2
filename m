From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Sun, 29 Oct 2023 21:44:54 +0000
Message-ID: <230380.rc1375518059@nixpkgs.nixlore.dev>
In-Reply-To: <230380.rc1373892167@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev> <230380.rc1373892167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#discussion_r1375518059
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/zwave-js.nix b/nixos/modules/services/home-automation/zwave-js.nix
> @@ -0,0 +1,150 @@
> [...]
> +        Z-Wave keys can be generated with:
> +
> +          {command}`< /dev/urandom tr -dc A-F0-9 | head -c32 ;echo`
> +
> +        ::: {.warning}
> +        A file in the nix store should not be used since it will be readable to
> +        all users.
> +        :::

I've added a link to the detailed upstream documentation of security keys and an example.
