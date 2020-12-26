From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: matrix-registration: init 1.0.0.dev4
Date: Sat, 26 Dec 2020 20:51:01 +0000
Message-ID: <107654.rc549030273@nixpkgs.nixlore.dev>
In-Reply-To: <107654.rc549028719@nixpkgs.nixlore.dev>
References: <107654@nixpkgs.nixlore.dev> <107654.rc549028719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107654#discussion_r549030273
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-registration/default.nix b/pkgs/servers/matrix-registration/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    sed -i -e '/alembic>/d' setup.py
> +  '';
> +
> +  propagatedBuildInputs = [
> +    pkgs.libsndfile

oh that's just remnants from my `shell.nix`
I think I can just remove this
