From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Thu, 26 Oct 2023 22:41:17 +0000
Message-ID: <230380.rc1373892167@nixpkgs.nixlore.dev>
In-Reply-To: <230380.patch.b2fccae80913@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev> <230380.patch.b2fccae80913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#discussion_r1373892167
X-GitHub-Login: mweinelt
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

Is there any upstream documentation we can reference, that explains what secret keys should be generated?
