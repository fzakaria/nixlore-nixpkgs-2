From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fritzing: 0.9.4-498 -> 0.9.6
Date: Thu, 03 Jun 2021 10:29:59 +0000
Message-ID: <125395.rc644678674@nixpkgs.nixlore.dev>
In-Reply-To: <125395.patch.b556b25aad59@nixpkgs.nixlore.dev>
References: <125395@nixpkgs.nixlore.dev> <125395.patch.b556b25aad59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125395#discussion_r644678674
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/fritzing/default.nix b/pkgs/applications/science/electronics/fritzing/default.nix
> @@ -5,41 +5,36 @@
> [...]
> +    sha256 = "1f4w0hz44n4iw1rc5vhcgzvlji54rf4yr8bvzkqv99hn2xf5pjgs";
>    };
>  
>    buildInputs = [ qtbase qtsvg qtserialport boost libgit2 ];
> -
>    nativeBuildInputs = [ qmake pkg-config qttools ];
>  
> -  patches = [(fetchpatch {

Please remove the unused fetchpatch from inputs.
