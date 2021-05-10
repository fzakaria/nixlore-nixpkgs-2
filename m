From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.qtfeedback: init at unstable-2018-09-03
Date: Mon, 10 May 2021 16:48:17 +0000
Message-ID: <121934.rc629515950@nixpkgs.nixlore.dev>
In-Reply-To: <121934.rc628083242@nixpkgs.nixlore.dev>
References: <121934@nixpkgs.nixlore.dev> <121934.rc628083242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121934#discussion_r629515950
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtfeedback/default.nix b/pkgs/development/libraries/qtfeedback/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    perl
> +    qmake
> +  ];
> +
> +  preConfigure = ''
> +    perl ${qtbase.dev}/bin/syncqt.pl -version ${lib.getVersion qtbase}

`leaveDotGit` causes the FODs to be really less reproducible.
