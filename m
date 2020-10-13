From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rep: init at 0.2.1
Date: Tue, 13 Oct 2020 22:51:35 +0000
Message-ID: <100448.rc504303046@nixpkgs.nixlore.dev>
In-Reply-To: <100448.patch.2c9ffab4e283@nixpkgs.nixlore.dev>
References: <100448@nixpkgs.nixlore.dev> <100448.patch.2c9ffab4e283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100448#discussion_r504303046
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rep/default.nix b/pkgs/development/tools/rep/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "eraserhd";
> +    repo = "rep";
> +    rev = "f71dfc3c99448827dd209f66ac20456a5d988506";
> +    sha256 = "07srigbcajxl6yfwnrqx9xz9hzwwx9m6lcskrg6xrw2i9gpkvqvv";
> +  };
> +
> +  buildInputs = [

This is to be a `nativeBuildInput`, isn't it? From the source code, it isn't a 'runtime dependency'.

https://github.com/eraserhd/rep/blob/f71dfc3c99448827dd209f66ac20456a5d988506/Makefile#L9
