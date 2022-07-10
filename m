From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peroxide: init at 0.5.0
Date: Sun, 10 Jul 2022 20:27:33 +0000
Message-ID: <181013.rc917442924@nixpkgs.nixlore.dev>
In-Reply-To: <181013.patch.22850f790400@nixpkgs.nixlore.dev>
References: <181013@nixpkgs.nixlore.dev> <181013.patch.22850f790400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181013#discussion_r917442924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/peroxide/default.nix b/pkgs/applications/networking/peroxide/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    longDescription = ''
> +      Peroxide is a fork of the official ProtonMail bridge that aims to be
> +      similar to Hydroxide while reusing as much code from the official bridge
> +      as possible.
> +    '';
> +  };
> +
> +  passthru.tests.peroxide = nixosTests.peroxide;

This goes before meta. We should probably correct it from where it was copied, too.
