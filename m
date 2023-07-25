From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plots: init at 0.8.5
Date: Tue, 25 Jul 2023 12:16:38 +0000
Message-ID: <244647.rc1273443461@nixpkgs.nixlore.dev>
In-Reply-To: <244647.patch.5ede8feb5c7d@nixpkgs.nixlore.dev>
References: <244647@nixpkgs.nixlore.dev> <244647.patch.5ede8feb5c7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244647#discussion_r1273443461
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plots/default.nix b/pkgs/applications/misc/plots/default.nix
> @@ -0,0 +1,77 @@
> +{ fetchFromGitHub
> +, gobject-introspection
> +, lib
> +, libadwaita
> +, python3Packages
> +, python3

I'm not sure if there's a style guide/recommendation about this, but given that `python3Packages.python == python3` and `python3.pkgs == python3Packages`, it looks slightly odd to me to take both as arguments when only one of them is needed. (Without any more data I'm not saying you need to change it, but just wanted to point it out.)
