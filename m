From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epub-thumbnailer: init unstable-2022-02-10
Date: Sun, 24 Apr 2022 01:18:50 +0000
Message-ID: <169883.rc857051239@nixpkgs.nixlore.dev>
In-Reply-To: <169883.rc856876137@nixpkgs.nixlore.dev>
References: <169883@nixpkgs.nixlore.dev> <169883.rc856876137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169883#discussion_r857051239
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/epub-thumbnailer/default.nix b/pkgs/tools/graphics/epub-thumbnailer/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0mv0zd74g4xfi2pvl8k0z6qvf1987lwk47ia8cyr51capk95p4rp";
> +  };
> +
> +  # The installer is a simple python script, so no tests nor build steps are necessary
> +  dontBuild = true;
> +  doCheck = false;

In this case, at least a `installCheckPhase` or a `testVersion` to make sure that the script is packaged correctly would be good enough.
