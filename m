From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maubot: init at 0.4.1
Date: Tue, 11 Jan 2022 03:14:43 +0000
Message-ID: <154261.rc781728465@nixpkgs.nixlore.dev>
In-Reply-To: <154261.rc781241071@nixpkgs.nixlore.dev>
References: <154261@nixpkgs.nixlore.dev> <154261.rc781241071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154261#discussion_r781728465
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/maubot/default.nix b/pkgs/tools/networking/maubot/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +        sha256 = "06bmxzssc66cblk1hamskyv5q3xf1nh1py3vi6dka4lkpxy7gfzb";
> +      };
> +    });
> +  };
> +};
> +in with python.pkgs; python.pkgs.buildPythonApplication rec {
> +  pname = "maubot";
> +  version = "0.2.0";

0.2.1 is a docker-only release using same code as 0.2.0
