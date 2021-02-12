From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-cid: init at 0.3.0
Date: Fri, 12 Feb 2021 20:50:40 +0000
Message-ID: <112940.rc575512352@nixpkgs.nixlore.dev>
In-Reply-To: <112940.rc575505240@nixpkgs.nixlore.dev>
References: <112940@nixpkgs.nixlore.dev> <112940.rc575505240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112940#discussion_r575512352
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-cid/default.nix b/pkgs/development/python-modules/py-cid/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +
> +  patches = [
> +    ./requirements.patch
> +  ];
> +
> +  nativeBuildInputs = [
> +    pytest-runner

Yeah, that seems to work just fine indeed.
