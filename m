From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ventoy-bin: init at 1.0.51
Date: Thu, 12 Aug 2021 09:33:57 +0000
Message-ID: <130824.rc687549746@nixpkgs.nixlore.dev>
In-Reply-To: <130824.patch.c6de81559eb1@nixpkgs.nixlore.dev>
References: <130824@nixpkgs.nixlore.dev> <130824.patch.c6de81559eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130824#discussion_r687549746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/ventoy-bin/fix-for-read-only-file-system.patch b/pkgs/tools/cd-dvd/ventoy-bin/fix-for-read-only-file-system.patch
> @@ -0,0 +1,118 @@
> [...]
> +-        exit 1
> +-    fi
> +-fi
> +-
> +-
> +@@ -322 +310 @@ if [ "$MODE" = "install" ]; then
> +-        mkdir ./tmp_mnt
> ++        path_to_mnt="$(mktemp -d)"

Is the directory deleted when the script aborts?
