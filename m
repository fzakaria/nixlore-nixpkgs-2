From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Wed, 23 Oct 2024 20:22:48 +0000
Message-ID: <216245.rc1813481490@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc1812128379@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc1812128379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1813481490
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/linux-enable-ir-emitter.nix b/nixos/modules/services/misc/linux-enable-ir-emitter.nix
> @@ -0,0 +1,69 @@
> [...]
> +          "hybrid-sleep.target"
> +          "hibernate.target"
> +          "suspend-then-hibernate.target"
> +        ];
> +      in
> +      {
> +        description = "Enable the infrared emitter";
> +        script = "${lib.getExe cfg.package} run";

Done
