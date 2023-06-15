From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] degrib: init at 2.25
Date: Thu, 15 Jun 2023 15:30:36 +0000
Message-ID: <237714.rc1231197454@nixpkgs.nixlore.dev>
In-Reply-To: <237714.rc1229520886@nixpkgs.nixlore.dev>
References: <237714@nixpkgs.nixlore.dev> <237714.rc1229520886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237714#discussion_r1231197454
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/degrib/default.nix b/pkgs/applications/science/misc/degrib/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = "2.25";
> +
> +  src = fetchTarball {
> +    url = "https://lamp.mdl.nws.noaa.gov/lamp/Data/degrib/download/archive/degrib-20200921.tar.gz";
> +    sha256 = "1md33zbp3bs85d0v2i77zyq4clabhzqpwg17jy9rnyn40dc1kjc7";
> +  };
> +
> +  buildInputs = [

Would `strictDeps = true;` settle this?
