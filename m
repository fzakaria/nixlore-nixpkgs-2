From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trse: init at 0.13.337
Date: Wed, 26 Jan 2022 15:57:36 +0000
Message-ID: <156846.rc792788103@nixpkgs.nixlore.dev>
In-Reply-To: <156846.rc792674228@nixpkgs.nixlore.dev>
References: <156846@nixpkgs.nixlore.dev> <156846.rc792674228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156846#discussion_r792788103
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/trse/default.nix b/pkgs/applications/editors/trse/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +, lua
> +, qmake
> +, qtbase
> +, wrapQtAppsHook
> +}:
> +
> +stdenv.mkDerivation {
> +  name = "trse";

Will fix.
