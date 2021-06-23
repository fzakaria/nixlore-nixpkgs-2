From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] add tonelib-gfx
Date: Wed, 23 Jun 2021 08:33:18 +0000
Message-ID: <127712.rc656879167@nixpkgs.nixlore.dev>
In-Reply-To: <127712.patch.082131efbf8e@nixpkgs.nixlore.dev>
References: <127712@nixpkgs.nixlore.dev> <127712.patch.082131efbf8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127712#discussion_r656879167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tonelib-gfx/default.nix b/pkgs/applications/audio/tonelib-gfx/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/
> +    dpkg -x $src $out

This line should be in the unpackPhase when I think about it more.
