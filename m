From: "oyren" <oyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtg: init at 0.4.0 (Getting Things GNOME)
Date: Wed, 05 Aug 2020 09:26:47 +0000
Message-ID: <94686.rc465594767@nixpkgs.nixlore.dev>
In-Reply-To: <94686.rc465530991@nixpkgs.nixlore.dev>
References: <94686@nixpkgs.nixlore.dev> <94686.rc465530991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94686#discussion_r465594767
X-GitHub-Login: oyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gtg/default.nix b/pkgs/applications/office/gtg/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    pycairo
> +    pygobject3
> +    lxml
> +    dbus-python
> +    gst-python

Ups that was a leftover, will be removed in the next pull-request with the other changes.
