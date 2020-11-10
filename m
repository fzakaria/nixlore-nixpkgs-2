From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] siril: init at 0.99.6
Date: Tue, 10 Nov 2020 22:06:41 +0000
Message-ID: <103338.rc520904162@nixpkgs.nixlore.dev>
In-Reply-To: <103338.patch.69741a7a483e@nixpkgs.nixlore.dev>
References: <103338@nixpkgs.nixlore.dev> <103338.patch.69741a7a483e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103338#discussion_r520904162
X-GitHub-Login: symphorien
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

this is a nativeBuildInput
