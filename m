From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alan: init at 3.0beta8
Date: Sun, 17 Apr 2022 19:51:58 +0000
Message-ID: <164982.rc851797329@nixpkgs.nixlore.dev>
In-Reply-To: <164982.rc851671218@nixpkgs.nixlore.dev>
References: <164982@nixpkgs.nixlore.dev> <164982.rc851671218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164982#discussion_r851797329
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/alan/default.nix b/pkgs/development/compilers/alan/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "alan";
> +  version = "3.0beta8";
> +
> +  src = fetchFromGitHub {
> +    owner = "alan-if";
> +    repo = "alan";
> +    rev = "v${version}";
> +    sha256 = "sha256:0zfg1frmb4yl39hk8h733bmlwk4rkikzfhvv7j34cxpdpsp7spzl";

Done
