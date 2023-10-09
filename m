From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] varnish72: drop, varnish73: drop, varnish74: init
Date: Mon, 09 Oct 2023 11:58:25 +0000
Message-ID: <259886.rc1350209718@nixpkgs.nixlore.dev>
In-Reply-To: <259886.patch.dbe4e6d2c048@nixpkgs.nixlore.dev>
References: <259886@nixpkgs.nixlore.dev> <259886.patch.dbe4e6d2c048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259886#discussion_r1350209718
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
> @@ -51,19 +51,9 @@ let
> [...]
>      hash = "sha256-UVkA2+tH/9MOs5BlyuAzFnmD7Pm9A6lDWic2B+HRKNs=";
>    };
> -  # EOL 2023-09-15
> -  varnish72 = common {
> -    version = "7.2.1";
> -    hash = "sha256-TZN9FyCo7BnFM/ly2TA6HJiJt7/KdDeJOuXCfPIEqUA=";
> -  };
> -  # EOL 2024-03-15

This date still matches what's on endoflife.date and hasn't passed yet. However, it will during the maintenance window for 23.11, if that's what you mean.

7.4 is out, but I seem to have missed that.
