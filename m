From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osqp: init at 0.6.0
Date: Wed, 29 Jul 2020 09:13:24 +0000
Message-ID: <93703.rc462156080@nixpkgs.nixlore.dev>
In-Reply-To: <93703.patch.c4734905247b@nixpkgs.nixlore.dev>
References: <93703@nixpkgs.nixlore.dev> <93703.patch.c4734905247b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93703#discussion_r462156080
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/osqp/default.nix b/pkgs/development/libraries/science/math/osqp/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv
> +, lib

`lib` is actually used only once in `meta = with lib; {`. In such case it would be better to use `meta = with stdenv.lib; {` and remove this line.
