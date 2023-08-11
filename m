From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librecast: init at 0.7-RC3
Date: Fri, 11 Aug 2023 05:13:15 +0000
Message-ID: <248431.rc1290901141@nixpkgs.nixlore.dev>
In-Reply-To: <248431.patch.4658f5ad469e@nixpkgs.nixlore.dev>
References: <248431@nixpkgs.nixlore.dev> <248431.patch.4658f5ad469e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248431#discussion_r1290901141
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librecast/default.nix b/pkgs/development/libraries/librecast/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "librecast";
> +    rev = "v${version}";
> +    sha256 = "sha256-AD3MpWg8Lp+VkizwYTuuS2YWM8e0xaMEavVIvwhSZRo=";
> +  };
> +  buildInputs = [ lcrq libsodium ];
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with lib; {

Same comment as other file.
