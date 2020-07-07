From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia-designer: init at 2020.4.1
Date: Tue, 07 Jul 2020 05:13:14 +0000
Message-ID: <92093.rc450614898@nixpkgs.nixlore.dev>
In-Reply-To: <92093.rc449906136@nixpkgs.nixlore.dev>
References: <92093@nixpkgs.nixlore.dev> <92093.rc449906136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92093#discussion_r450614898
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/insomnia/designer.nix b/pkgs/development/web/insomnia/designer.nix
> @@ -0,0 +1,92 @@
> [...]
> +  ];
> +in stdenv.mkDerivation rec {
> +  pname = "insomnia-designer";
> +  version = "2020.2.2";
> +
> +  src = fetchurl {
> +    url =
> +      "https://github.com/Kong/insomnia/releases/download/designer@${version}/Insomnia.Designer-${version}.deb";

I took the same approach as the currently available insomnia. I imagine is feasible to build it from source but I didn't try it and this worked well enough for me.
