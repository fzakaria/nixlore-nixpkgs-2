From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] kotlin-language-server: init at 0.7.0
Date: Mon, 23 Nov 2020 22:45:31 +0000
Message-ID: <103865.rc529044640@nixpkgs.nixlore.dev>
In-Reply-To: <103865@nixpkgs.nixlore.dev>
References: <103865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103865#discussion_r529044640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kotlin-language-server/default.nix b/pkgs/development/tools/kotlin-language-server/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +        sha256 = "1nsfird6mxzi2cx6k2dlvlsn3ipdf4l1grd4iwz42y3ihm8drgpa";
> +    };
> +
> +    buildInputs = [ jre ];
> +
> +    installPhase = ''
> +        mkdir $out
> +        cp -r $src/* $out

This can be done with install in one command.
