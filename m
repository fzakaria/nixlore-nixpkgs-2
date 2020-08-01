From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autotiling: init at 1.1
Date: Sat, 01 Aug 2020 03:41:22 +0000
Message-ID: <94203.rc463916760@nixpkgs.nixlore.dev>
In-Reply-To: <94203.rc462715677@nixpkgs.nixlore.dev>
References: <94203@nixpkgs.nixlore.dev> <94203.rc462715677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94203#discussion_r463916760
X-GitHub-Login: ryantm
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

I looked through the project and there appear to be no tests.
