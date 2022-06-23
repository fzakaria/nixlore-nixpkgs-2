From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkwave: support darwin build
Date: Thu, 23 Jun 2022 20:04:59 +0000
Message-ID: <178552.rc905410666@nixpkgs.nixlore.dev>
In-Reply-To: <178552.patch.0aec6813da2c@nixpkgs.nixlore.dev>
References: <178552@nixpkgs.nixlore.dev> <178552.patch.0aec6813da2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178552#discussion_r905410666
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/gtkwave/default.nix b/pkgs/applications/science/electronics/gtkwave/default.nix
> @@ -37,6 +44,6 @@ stdenv.mkDerivation rec {
>      homepage = "http://gtkwave.sourceforge.net";
>      license = lib.licenses.gpl2Plus;
>      maintainers = with lib.maintainers; [ thoughtpolice ];

Will you maintain the darwin port?
