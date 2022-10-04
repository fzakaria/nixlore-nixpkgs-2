From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ihp-new: init at 0.20.0
Date: Tue, 04 Oct 2022 06:15:59 +0000
Message-ID: <189561.rc986469853@nixpkgs.nixlore.dev>
In-Reply-To: <189561.rc986168988@nixpkgs.nixlore.dev>
References: <189561@nixpkgs.nixlore.dev> <189561.rc986168988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189561#discussion_r986469853
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/ihp-new/default.nix b/pkgs/development/web/ihp-new/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  dontConfigure = true;
> +  sourceRoot = "source/ProjectGenerator";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    install -Dm755 -v bin/ihp-new -t $out/bin

Fixed 👍
