From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feeds: init at 0.16.1
Date: Sun, 05 Jul 2020 17:26:49 +0000
Message-ID: <92339.rc449900169@nixpkgs.nixlore.dev>
In-Reply-To: <92339.rc449888146@nixpkgs.nixlore.dev>
References: <92339@nixpkgs.nixlore.dev> <92339.rc449888146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92339#discussion_r449900169
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/feeds/default.nix b/pkgs/applications/networking/feedreaders/feeds/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +      ];
> +      platforms = platforms.linux;
> +    };
> +  };
> +in
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "feeds-unstable";
> +  version = "22-06-2020";

Except for the version format, this looks good to me. Thanks @pbogdan!
