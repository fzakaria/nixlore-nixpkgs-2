From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r2mod_cli: init at 1.0.5
Date: Sun, 29 Nov 2020 21:05:43 +0000
Message-ID: <105391.rc532266255@nixpkgs.nixlore.dev>
In-Reply-To: <105391.patch.ba5e56f3e6bf@nixpkgs.nixlore.dev>
References: <105391@nixpkgs.nixlore.dev> <105391.patch.ba5e56f3e6bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105391#discussion_r532266255
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/r2mod_cli/default.nix b/pkgs/games/r2mod_cli/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    sha256 = "1g64f8ms7yz4rzm6xb93agc08kh9sbwkhvq35dpfhvi6v59j3n5m";
> +
> +  };
> +
> +  buildInputs = [
> +    jq
> +    makeWrapper
> +    p7zip

You shouldn't need `p7zip` neither `jq` here.
