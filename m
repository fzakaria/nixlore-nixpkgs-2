From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Thu, 21 Dec 2023 09:40:16 +0000
Message-ID: <251687.rc1433816053@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1433816053
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/cryptpad/default.nix b/pkgs/servers/web-apps/cryptpad/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  '';
> +
> +  passthru.tests.cryptpad = nixosTests.cryptpad;
> +
> +  meta = {
> +    description = "Collaborative office suite, end-to-end encrypted and open-source.";
> +    homepage = "https://cryptpad.org/";
> +    license = lib.licenses.agpl3;

@drupol 
Is this correct or should this be `agpl3Only` instead?
See https://github.com/NixOS/nixpkgs/blob/master/lib/licenses.nix#L1216 https://github.com/NixOS/nixpkgs/blob/master/lib/licenses.nix#L63 and https://github.com/cryptpad/cryptpad/blob/main/LICENSE
