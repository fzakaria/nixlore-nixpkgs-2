From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ducc0: init at 0.23.0
Date: Thu, 12 May 2022 08:42:36 +0000
Message-ID: <172545.rc871109678@nixpkgs.nixlore.dev>
In-Reply-To: <172545.patch.47055affcb95@nixpkgs.nixlore.dev>
References: <172545@nixpkgs.nixlore.dev> <172545.patch.47055affcb95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172545#discussion_r871109678
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ducc0/default.nix b/pkgs/development/python-modules/ducc0/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.mpcdf.mpg.de";
> +    owner = "mtr";
> +    repo = "ducc";
> +    rev = "ducc0_" + builtins.replaceStrings ["."] ["_"] version;

@fabaff thanks for your helpful comments. Apart from integrating these, I also updated this line here. I hope it is fine.
