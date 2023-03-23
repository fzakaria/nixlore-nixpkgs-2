From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] CLOSED shavee: init at 0.5.1
Date: Thu, 23 Mar 2023 06:19:32 +0000
Message-ID: <220515.rc1145721989@nixpkgs.nixlore.dev>
In-Reply-To: <220515.patch.cc67a7268f12@nixpkgs.nixlore.dev>
References: <220515@nixpkgs.nixlore.dev> <220515.patch.cc67a7268f12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220515#discussion_r1145721989
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/shavee/default.nix b/pkgs/applications/misc/shavee/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +      openssl
> +      zlib
> +      pam

Can you please remove 2 spaces here to align this list with all other indentations and have 2 spaces per level?
