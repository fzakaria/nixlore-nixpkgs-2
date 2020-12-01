From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ideamaker: init at 4.0.1
Date: Tue, 01 Dec 2020 07:54:41 +0000
Message-ID: <105520.rc533133886@nixpkgs.nixlore.dev>
In-Reply-To: <105520.patch.8c49bed73dc9@nixpkgs.nixlore.dev>
References: <105520@nixpkgs.nixlore.dev> <105520.patch.8c49bed73dc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105520#discussion_r533133886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ideamaker/default.nix b/pkgs/applications/misc/ideamaker/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  buildInputs = [
> +    curl
> +    gcc.cc.lib
> +    libGLU
> +    libcork
> +    qt5.qtbase
> +    qt5.qtserialport
> +    quazip_qt4

You are sure you do not want to use quazip_qt5? Pulling in qt4 looks like a mistake when qt5 is already used.
