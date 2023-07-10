From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] croodle: init at 0.6.2
Date: Mon, 10 Jul 2023 19:18:26 +0000
Message-ID: <242287.rc1258736081@nixpkgs.nixlore.dev>
In-Reply-To: <242287.rc1257937917@nixpkgs.nixlore.dev>
References: <242287@nixpkgs.nixlore.dev> <242287.rc1257937917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242287#discussion_r1258736081
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/croodle/default.nix b/pkgs/servers/web-apps/croodle/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +       */
> +      'debug' => getenv('CROODLE__DEBUG') ?: ${lib.boolToString debug}
> +    );
> +  '';
> +
> +in
> +
> +stdenvNoCC.mkDerivation rec {

Can you please elaborate?
