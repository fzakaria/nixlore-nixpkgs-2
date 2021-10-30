From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gaphor: init at 2.6.5
Date: Sat, 30 Oct 2021 13:54:57 +0000
Message-ID: <142708.rc739656986@nixpkgs.nixlore.dev>
In-Reply-To: <142708.patch.992b117aae76@nixpkgs.nixlore.dev>
References: <142708@nixpkgs.nixlore.dev> <142708.patch.992b117aae76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142708#discussion_r739656986
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gaphor/default.nix b/pkgs/tools/misc/gaphor/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  format = "pyproject";
> +
> +  src = python3.pkgs.fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-IFsbWx5lblKsnEibVihM6ZPRoydXC+JM1gdZEUUTKxw=";
> +  };
> +
> +  strictDeps = false;

Why is this required? Please add a comment.
