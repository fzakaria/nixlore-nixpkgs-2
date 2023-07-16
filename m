From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tijolo: init at 0.7.3
Date: Sun, 16 Jul 2023 14:19:47 +0000
Message-ID: <243768.rc1264692799@nixpkgs.nixlore.dev>
In-Reply-To: <243768.rc1264682632@nixpkgs.nixlore.dev>
References: <243768@nixpkgs.nixlore.dev> <243768.rc1264682632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243768#discussion_r1264692799
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/tijolo/default.nix b/pkgs/applications/editors/tijolo/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  doCheck = false;
> +  doInstallCheck = false;
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    make

It seems there's an open issue to tackle this (with a workaround) https://github.com/NixOS/nixpkgs/issues/28047
