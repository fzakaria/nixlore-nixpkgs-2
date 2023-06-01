From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hishtory: init at 0.208
Date: Thu, 01 Jun 2023 21:39:44 +0000
Message-ID: <235396.rc1213710819@nixpkgs.nixlore.dev>
In-Reply-To: <235396.patch.a5ba71196892@nixpkgs.nixlore.dev>
References: <235396@nixpkgs.nixlore.dev> <235396.patch.a5ba71196892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235396#discussion_r1213710819
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/hishtory/default.nix b/pkgs/shells/hishtory/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  excludedPackages = [ "backend/server" ];
> +
> +  postInstall = ''
> +    mkdir -p $out/share/hishtory
> +    cp client/lib/config.* $out/share/hishtory
> +  '';
> +
> +  doCheck = false;

Why disabling the tests ?
