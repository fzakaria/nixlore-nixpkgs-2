From: "pnmadelaine" <pnmadelaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amaranth: patch out use of deprecated jinja2 function
Date: Tue, 17 May 2022 14:15:47 +0000
Message-ID: <173053.rc874874879@nixpkgs.nixlore.dev>
In-Reply-To: <173053.rc874307148@nixpkgs.nixlore.dev>
References: <173053@nixpkgs.nixlore.dev> <173053.rc874307148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173053#discussion_r874874879
X-GitHub-Login: pnmadelaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amaranth/default.nix b/pkgs/development/python-modules/amaranth/default.nix
> @@ -57,6 +57,8 @@ buildPythonPackage rec {
>      substituteInPlace setup.py \
>        --replace "Jinja2~=2.11" "Jinja2>=2.11" \
>        --replace "pyvcd~=0.2.2" "pyvcd"
> +    substituteInPlace amaranth/build/plat.py \

done!
