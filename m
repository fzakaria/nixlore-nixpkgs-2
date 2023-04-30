From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodiPackages.infotagger: init at 0.0.7
Date: Sun, 30 Apr 2023 17:18:53 +0000
Message-ID: <227041.rc1181265337@nixpkgs.nixlore.dev>
In-Reply-To: <227041.rc1181131698@nixpkgs.nixlore.dev>
References: <227041@nixpkgs.nixlore.dev> <227041.rc1181131698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227041#discussion_r1181265337
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/infotagger/default.nix b/pkgs/applications/video/kodi/addons/infotagger/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    };
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/jurialmunkey/script.module.infotagger";
> +    description = "Wrapper for new Nexus InfoTagVideo ListItem methods to maintain backwards compatibility";
> +    # No license.
> +    # license = ?;

Thank you! This should be fixed!
