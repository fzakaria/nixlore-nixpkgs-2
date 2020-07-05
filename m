From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pypubsub: init at 4.0.3
Date: Sun, 05 Jul 2020 23:38:35 +0000
Message-ID: <92385.rc449931502@nixpkgs.nixlore.dev>
In-Reply-To: <92385.rc449930382@nixpkgs.nixlore.dev>
References: <92385@nixpkgs.nixlore.dev> <92385.rc449930382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92385#discussion_r449931502
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypubsub/default.nix b/pkgs/development/python-modules/pypubsub/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +     Python  and works on Python 3.3+. It is centered on the notion of a topic;
> +     senders publish messages of a given topic, and listeners subscribe to
> +     messages of a given topic, all inside the same process. The package also
> +     supports a variety of advanced features that facilitate debugging and
> +     maintaining topics and messages in larger desktop- or server-based
> +     applications.
> +    '';
> +    license = licenses.bsd2;

This way?
maintainers = with maintainers; [ tfmoraes ];
