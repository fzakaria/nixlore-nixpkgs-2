From: "joachimschmidt557" <joachimschmidt557@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clblast: init at 1.5.3
Date: Sun, 21 May 2023 14:16:19 +0000
Message-ID: <232897.rc1199774978@nixpkgs.nixlore.dev>
In-Reply-To: <232897.rc1199688271@nixpkgs.nixlore.dev>
References: <232897@nixpkgs.nixlore.dev> <232897.rc1199688271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232897#discussion_r1199774978
X-GitHub-Login: joachimschmidt557
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/clblast/default.nix b/pkgs/development/libraries/science/math/clblast/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "clblast";
> +  version = "1.5.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "CNugteren";
> +    repo = "CLBlast";
> +    rev = "${version}";
> +    sha256 = "0a4rfpg5523ckcvfarkpqaq6crhg9nnkyr2bj0j07w3dapx6slyl";

I changed it to an SRI hash.
