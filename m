From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] siril: init at 0.99.6
Date: Tue, 10 Nov 2020 22:15:57 +0000
Message-ID: <103338.rc520908805@nixpkgs.nixlore.dev>
In-Reply-To: <103338.rc520904162@nixpkgs.nixlore.dev>
References: <103338@nixpkgs.nixlore.dev> <103338.rc520904162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103338#discussion_r520908805
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/siril/default.nix b/pkgs/applications/science/astronomy/siril/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    sha256 = "0prfj6lkzn959gz649hl1kbzpkn509zk3c2x6lrp6kpdssgb3nzy";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ meson ninja git pkg-config cmake ];
> +  buildInputs = [
> +    gtk3
> +    wrapGAppsHook

Moved wrapGAppsHook to nativeBuildInputs in latest commit. Thanks for the review.
