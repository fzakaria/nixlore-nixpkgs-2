From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39packages.mpldatacursor: init at 0.7.1
Date: Tue, 24 Aug 2021 09:59:55 +0000
Message-ID: <135534.rc694703892@nixpkgs.nixlore.dev>
In-Reply-To: <135534.patch.8349ef5050b8@nixpkgs.nixlore.dev>
References: <135534@nixpkgs.nixlore.dev> <135534.patch.8349ef5050b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135534#discussion_r694703892
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpldatacursor/default.nix b/pkgs/development/python-modules/mpldatacursor/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  # No tests included in archive
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/joferkington/mpldatacursor";
> +    description = "Interactive data cursors for matplotlib";
> +    license = licenses.mit;

New packages need a maintainer.
