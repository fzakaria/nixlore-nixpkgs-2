From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcm: init at 1.4.0
Date: Mon, 27 Jun 2022 16:04:25 +0000
Message-ID: <178888.rc907549805@nixpkgs.nixlore.dev>
In-Reply-To: <178888.patch.6e4140dac9c5@nixpkgs.nixlore.dev>
References: <178888@nixpkgs.nixlore.dev> <178888.patch.6e4140dac9c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178888#discussion_r907549805
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lcm/default.nix b/pkgs/development/libraries/lcm/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    cmake
> +  ];
> +
> +  buildInputs = [
> +    glib
> +  ];
> +
> +  meta = with lib; {

Missing platforms
