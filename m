From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] OpenWebRX: init, nixos/openwebrx
Date: Wed, 10 Nov 2021 00:05:23 +0000
Message-ID: <145257.rc746144820@nixpkgs.nixlore.dev>
In-Reply-To: <145257.rc746108953@nixpkgs.nixlore.dev>
References: <145257@nixpkgs.nixlore.dev> <145257.rc746108953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145257#discussion_r746144820
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/openwebrx/default.nix b/pkgs/applications/radio/openwebrx/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +    src = fetchFromGitHub {
> +      owner = "jketterl";
> +      repo = pname;
> +      rev = version;
> +      sha256 = "1j80zclg1cl5clqd00qqa16prz7cyc32bvxqz2mh540cirygq24w";
> +    };
> +

It already picks up the contained tests.
