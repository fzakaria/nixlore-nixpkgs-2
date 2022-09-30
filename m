From: "brendon-boldt" <brendon-boldt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cool-retro-term 1.1.1 -> 1.2.0
Date: Fri, 30 Sep 2022 02:49:47 +0000
Message-ID: <191829.rc984164832@nixpkgs.nixlore.dev>
In-Reply-To: <191829.rc981888496@nixpkgs.nixlore.dev>
References: <191829@nixpkgs.nixlore.dev> <191829.rc981888496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191829#discussion_r984164832
X-GitHub-Login: brendon-boldt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/cool-retro-term/default.nix b/pkgs/applications/terminal-emulators/cool-retro-term/default.nix
> @@ -1,22 +1,22 @@
> [...]
>      rev = version;
> -    sha256 = "0mird4k88ml6y61hky2jynrjmnxl849fvhsr5jfdlnv0i7r5vwi5";
> +    sha256 = "PewHLVmo+RTBHIQ/y2FBkgXsIvujYd7u56JdFC10B4c=";
>    };
>  
>    patchPhase = ''
>      sed -i -e '/qmltermwidget/d' cool-retro-term.pro
>    '';

Refactored as suggested; thank you.
