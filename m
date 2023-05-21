From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcpr: init at 1.10.2
Date: Sun, 21 May 2023 07:19:49 +0000
Message-ID: <231158.rc1199711047@nixpkgs.nixlore.dev>
In-Reply-To: <231158.patch.457acb926502@nixpkgs.nixlore.dev>
References: <231158@nixpkgs.nixlore.dev> <231158.patch.457acb926502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231158#discussion_r1199711047
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcpr/default.nix b/pkgs/development/libraries/libcpr/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  inherit version;
> +
> +  outputs = [ "out" "dev" ];
> +
> +  src = fetchFromGitHub {
> +    owner = "libcpr";
> +    repo = "cpr";
> +    rev = "1.10.2";

Any reason why not `rev = version;`?
