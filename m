From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc3-plugins: init at 3.11.1
Date: Sat, 03 Dec 2022 07:22:38 +0000
Message-ID: <142626.rc1038743249@nixpkgs.nixlore.dev>
In-Reply-To: <142626.patch.ea717c7b8f9f@nixpkgs.nixlore.dev>
References: <142626@nixpkgs.nixlore.dev> <142626.patch.ea717c7b8f9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142626#discussion_r1038743249
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sc3-plugins/default.nix b/pkgs/development/libraries/sc3-plugins/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  meta = with lib; {
> +    description = "Synths and other tools for SuperCollider";
> +    homepage = "https://supercollider.github.io/";
> +    license = "GPL version 2.0";
> +    branch = "Version-3.11.1";
> +    platforms = lib.platforms.linux;
> +    maintainers = [ maintainers.jeffBrown ];
> +  };

generally `meta` is the last section in the derivation
