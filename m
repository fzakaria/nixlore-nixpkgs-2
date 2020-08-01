From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autotiling: init at 1.1
Date: Sat, 01 Aug 2020 03:46:40 +0000
Message-ID: <94203.rc463917129@nixpkgs.nixlore.dev>
In-Reply-To: <94203.rc462715677@nixpkgs.nixlore.dev>
References: <94203@nixpkgs.nixlore.dev> <94203.rc462715677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94203#discussion_r463917129
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/autotiling/default.nix b/pkgs/misc/autotiling/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0hwvy9bxwv9fakqqiyrkmpckxgm0z85c240p84ibdhja9sm086v0";
> +  };
> +
> +  propagatedBuildInputs = [ i3ipc importlib-metadata ];
> +  doCheck = false;

okay, i thought that nix had its own tests. in the future i will mention it in the description if there are no tests.
