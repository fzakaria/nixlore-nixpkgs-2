From: "barinov274" <barinov274@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unigine-superposition: init at 1.1
Date: Mon, 21 Mar 2022 06:23:59 +0000
Message-ID: <163820.rc830783911@nixpkgs.nixlore.dev>
In-Reply-To: <163820.rc830650759@nixpkgs.nixlore.dev>
References: <163820@nixpkgs.nixlore.dev> <163820.rc830650759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163820#discussion_r830783911
X-GitHub-Login: barinov274
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine-superposition/default.nix b/pkgs/applications/graphics/unigine-superposition/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +
> +in
> +
> + /*
> +  * We can patch the "/bin/superposition", but "/bin/launcher" checks it for changes.
> +  * For that we need use a buildFHSUserEnv.
> +  * FHS simulates a classic linux shell
> +  */

error: syntax error, unexpected UPDATE, at /home/max/Документы/nixpkgs/pkgs/applications/graphics/unigine-superposition/default.nix:104:1
