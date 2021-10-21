From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flirc: init at 3.24.3
Date: Thu, 21 Oct 2021 13:36:14 +0000
Message-ID: <142433.rc733685091@nixpkgs.nixlore.dev>
In-Reply-To: <142433.patch.13396c4a9a5d@nixpkgs.nixlore.dev>
References: <142433@nixpkgs.nixlore.dev> <142433.patch.13396c4a9a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142433#discussion_r733685091
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/flirc/default.nix b/pkgs/applications/video/flirc/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +mkDerivation rec {
> +  pname = "flirc";
> +  version = "3.24.3";
> +
> +  src = fetchurl {
> +    # womp womp... no stable url :-(
> +    url = "http://apt.flirc.tv/arch/x86_64/flirc.latest.x86_64.tar.gz";

Please upload it to web.archive.org.
