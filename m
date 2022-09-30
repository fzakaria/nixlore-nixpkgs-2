From: "brendon-boldt" <brendon-boldt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cool-retro-term 1.1.1 -> 1.2.0
Date: Fri, 30 Sep 2022 02:49:18 +0000
Message-ID: <191829.rc984164611@nixpkgs.nixlore.dev>
In-Reply-To: <191829.rc981888520@nixpkgs.nixlore.dev>
References: <191829@nixpkgs.nixlore.dev> <191829.rc981888520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191829#discussion_r984164611
X-GitHub-Login: brendon-boldt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/cool-retro-term/default.nix b/pkgs/applications/terminal-emulators/cool-retro-term/default.nix
> @@ -1,22 +1,22 @@
> [...]
>    };
>  
>    patchPhase = ''
>      sed -i -e '/qmltermwidget/d' cool-retro-term.pro
>    '';
>  
> -  buildInputs = [ qtbase qtquick1 qmltermwidget qtquickcontrols qtgraphicaleffects ];
> +  buildInputs = [ qtbase qtquick1 qmltermwidget qtquickcontrols2 qtgraphicaleffects ];

Added `qtquickcontrols` in as a conditional dependency for Darwin.
