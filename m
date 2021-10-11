From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-debug-toolbar: init at 3.2.2
Date: Mon, 11 Oct 2021 18:55:13 +0000
Message-ID: <137662.rc726503937@nixpkgs.nixlore.dev>
In-Reply-To: <137662.patch.ffc27bb0db8b@nixpkgs.nixlore.dev>
References: <137662@nixpkgs.nixlore.dev> <137662.patch.ffc27bb0db8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137662#discussion_r726503937
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-debug-toolbar/default.nix b/pkgs/development/python-modules/django-debug-toolbar/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    rev = version;
> +    sha256 = "1dgb3s449nasbnqd5xfikxrfhwwilwlgrw9nv4bfkapvkzpdszjk";
> +  };
> +
> +  nativeBuildInputs = [
> +    sphinx
> +    sphinxcontrib-spelling
> +  ];

I don't think this actually accomplishes anything, as I can't find docs in the resulting output.
