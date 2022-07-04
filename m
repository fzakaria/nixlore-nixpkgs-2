From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/openwebrx: add more codecs
Date: Mon, 04 Jul 2022 11:14:49 +0000
Message-ID: <180039.rc912899300@nixpkgs.nixlore.dev>
In-Reply-To: <180039.patch.10565fccde3c@nixpkgs.nixlore.dev>
References: <180039@nixpkgs.nixlore.dev> <180039.patch.10565fccde3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180039#discussion_r912899300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/m17-cxx-demod/default.nix b/pkgs/applications/radio/m17-cxx-demod/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mobilinkd";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-mvppkFBmmPVqvlqIqrbwGrOBih5zS5sZrV/usEhHiws=";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkg-config boost ];

You are sure about boost here? Usually libs like it go to buildInputs.
