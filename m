From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] laspy: init at 2.3.0
Date: Tue, 21 Feb 2023 03:14:39 +0000
Message-ID: <212331.rc1112492241@nixpkgs.nixlore.dev>
In-Reply-To: <212331.patch.22ba026243ef@nixpkgs.nixlore.dev>
References: <212331@nixpkgs.nixlore.dev> <212331.patch.22ba026243ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212331#discussion_r1112492241
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/laszip/default.nix b/pkgs/development/python-modules/laszip/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  # There are no tests, and pytest causes stdenv setup script to crash in the
> +  # case of no tests here
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "laszip" ];
> +
> +  meta = with lib; {
> +    license = licenses.mit;

Not that this really matters, but could you move it below `description` and `homepage` like the other package in this PR does?
