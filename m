From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mariadb: init at 1.0.9
Date: Sat, 11 Dec 2021 09:38:06 +0000
Message-ID: <150004.rc767135100@nixpkgs.nixlore.dev>
In-Reply-To: <150004.rc767133293@nixpkgs.nixlore.dev>
References: <150004@nixpkgs.nixlore.dev> <150004.rc767133293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150004#discussion_r767135100
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mariadb/default.nix b/pkgs/development/python-modules/mariadb/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-S3sbMHowo8sSJy2bHcoNE7Zr09QVtKzrCkB/CYPzQaM=";
> +    extension = "zip";
> +  };
> +
> +  nativeBuildInputs = [

Command `mariadb_config` is required in `setuptoolsBuildPhase`,
If I changed it to `buildInputs`, it cannot build...
