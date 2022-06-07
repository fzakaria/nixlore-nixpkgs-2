From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Tue, 07 Jun 2022 23:44:44 +0000
Message-ID: <170953.rc891792667@nixpkgs.nixlore.dev>
In-Reply-To: <170953.rc891774172@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev> <170953.rc891774172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#discussion_r891792667
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
> @@ -0,0 +1,291 @@
> [...]
> +          "~@cpu-emulation"
> +          "~@obsolete"
> +        ];
> +        SystemCallErrorNumber = "EPERM";
> +        ProtectHostname = true;
> +      };
> +
> +      environment = lib.recursiveUpdate {

newam's the original author. Didn't catch that one. As everything is a string, I guess `//` is exactly the same. Updating right now
