From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feeds: init at 0.16.1
Date: Sun, 05 Jul 2020 15:37:41 +0000
Message-ID: <92339.rc449890465@nixpkgs.nixlore.dev>
In-Reply-To: <92339.rc449890155@nixpkgs.nixlore.dev>
References: <92339@nixpkgs.nixlore.dev> <92339.rc449890155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92339#discussion_r449890465
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/feeds/default.nix b/pkgs/applications/networking/feedreaders/feeds/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +        maintainers.pbogdan
> +      ];
> +      platforms = platforms.linux;
> +    };
> +  };
> +in
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "feeds-unstable";

I just noticed that @pbogdan mentioned that the latest release version doesn't work, so I deleted my comments related to it.
