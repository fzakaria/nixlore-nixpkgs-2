From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neothesia: init at unstable-2024-07-21
Date: Tue, 14 Nov 2023 14:03:22 +0000
Message-ID: <256882.rc1392629591@nixpkgs.nixlore.dev>
In-Reply-To: <256882.rc1390546545@nixpkgs.nixlore.dev>
References: <256882@nixpkgs.nixlore.dev> <256882.rc1390546545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256882#discussion_r1392629591
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/neothesia/default.nix b/pkgs/applications/audio/neothesia/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    rev = "d724865059e876f14a3b92ba18a1c5dbe3485131";
> +    hash = "sha256-CnVfv0iCuUgZcmtpxg8+wgG7r8HsLdKgjCbbNu5o76c=";
> +  };
> +
> +  strictDeps = true;
> +  nativeBuildInputs = [
> +    pkg-config
> +    cmake

not getting any errors without atkmm anymore either. pretty sure it was needed at some point.
