From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdrmerge: init at unstable-2020-11-12
Date: Sat, 29 Jan 2022 02:34:29 +0000
Message-ID: <157087.rc794986883@nixpkgs.nixlore.dev>
In-Reply-To: <157087.rc794441961@nixpkgs.nixlore.dev>
References: <157087@nixpkgs.nixlore.dev> <157087.rc794441961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157087#discussion_r794986883
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hdrmerge/default.nix b/pkgs/applications/graphics/hdrmerge/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    exec = "@out@/bin/hdrmerge -F";
> +    categories = "Graphics;";
> +    mimeType = "image/x-dcraw;image/x-adobe-dng";
> +    terminal = false;
> +  };
> +
> +  postInstallPhase =
> +    ''

When I apply this, I get `cp: cannot stat 'data/images/logo.png': No such file or directory` which is weird. What is the difference between `postInstallPhase` and `postInstall`?
