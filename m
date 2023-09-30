From: "jakuzure" <jakuzure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roam-research: add aarch64-darwin and x86_64-darwin support
Date: Sat, 30 Sep 2023 18:11:40 +0000
Message-ID: <258236.rc1341994201@nixpkgs.nixlore.dev>
In-Reply-To: <258236.rc1341992562@nixpkgs.nixlore.dev>
References: <258236@nixpkgs.nixlore.dev> <258236.rc1341992562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258236#discussion_r1341994201
X-GitHub-Login: jakuzure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/roam-research/linux.nix b/pkgs/applications/office/roam-research/linux.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  nativeBuildInputs = [ dpkg ];
> +
> +  unpackPhase = ''
> +    mkdir pkg
> +    dpkg-deb -x $src pkg
> +    sourceRoot=pkg
> +  '';

seems like you're right, I removed that section
