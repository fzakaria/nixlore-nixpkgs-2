From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Sun, 05 Jun 2022 09:26:49 +0000
Message-ID: <175919.rc889671056@nixpkgs.nixlore.dev>
In-Reply-To: <175919.rc889600124@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.rc889600124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r889671056
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/segno/default.nix b/pkgs/development/python-modules/segno/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-+OEXG5OvrZ5Ft7IO/7zodf+SgiRF+frwjltrBENNnHo=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    sphinx
> +    sphinx-paramlinks
> +    sphinx_rtd_theme

Ah good catch, yes! I've removed them - and sphix-paramlinks as it isn't used anymore.
