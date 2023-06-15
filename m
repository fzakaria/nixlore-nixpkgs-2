From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] semantic-release: init at 21.0.5
Date: Thu, 15 Jun 2023 01:14:52 +0000
Message-ID: <236683.rc1230313757@nixpkgs.nixlore.dev>
In-Reply-To: <236683.patch.0a4512bdaa7d@nixpkgs.nixlore.dev>
References: <236683@nixpkgs.nixlore.dev> <236683.patch.0a4512bdaa7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236683#discussion_r1230313757
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/semantic-release/default.nix b/pkgs/development/tools/semantic-release/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  dontNpmBuild = true;
> +
> +  nativeBuildInputs = [
> +    python3
> +  ] ++ lib.optional stdenv.isDarwin cctools;
> +
> +  # Fixes `semantic-release --version` output

It is a bit funny that a package about semantic version needs a fixup on semantic version...
