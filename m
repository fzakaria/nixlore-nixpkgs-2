From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kivy: init at 2.0.0
Date: Mon, 23 Nov 2020 20:36:01 +0000
Message-ID: <104694.rc528980228@nixpkgs.nixlore.dev>
In-Reply-To: <104694.rc528975326@nixpkgs.nixlore.dev>
References: <104694@nixpkgs.nixlore.dev> <104694.rc528975326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104694#discussion_r528980228
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    cython
> +  ];
> +
> +  buildInputs = [
> +    kivy-garden
> +    requests
> +    docutils
> +    pygments

Fixed as well. I left it like this because there was some previous discussion as to whether `pygments` are actually a runtime dependency for kivy. I think it is though.
