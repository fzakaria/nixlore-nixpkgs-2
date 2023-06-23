From: "AngryAnt" <AngryAnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamback: init at 0.3.6
Date: Fri, 23 Jun 2023 07:58:38 +0000
Message-ID: <231659.rc1239498531@nixpkgs.nixlore.dev>
In-Reply-To: <231659.rc1238373377@nixpkgs.nixlore.dev>
References: <231659@nixpkgs.nixlore.dev> <231659.rc1238373377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231659#discussion_r1239498531
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/steamback/default.nix b/pkgs/tools/games/steamback/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    "async-tkinter-loop"
> +    "platformdirs"
> +    "Pillow"
> +  ];
> +
> +  makeWrapperArgs = [
> +    ''--prefix TK_LIBRARY : "${pkgs.tk}/lib/tk8.6"''
> +  ];

Ah excellent! This PR has been a while underway and I did not notice. Thanks! :)
