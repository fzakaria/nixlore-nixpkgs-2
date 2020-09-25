From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hotdoc: init at 0.12.2
Date: Fri, 25 Sep 2020 16:10:10 +0000
Message-ID: <98767.rc495090746@nixpkgs.nixlore.dev>
In-Reply-To: <98767.rc495084521@nixpkgs.nixlore.dev>
References: <98767@nixpkgs.nixlore.dev> <98767.rc495084521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98767#discussion_r495090746
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hotdoc/default.nix b/pkgs/development/tools/hotdoc/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  buildInputs = [
> +    glib
> +    json-glib
> +    libxml2
> +  ];
> +
> +  checkInputs = [
> +    python3Packages.networkx

Never mind, it moved to propagated.
