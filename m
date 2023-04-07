From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lssecret: init at `722013dc`
Date: Fri, 07 Apr 2023 01:03:22 +0000
Message-ID: <202089.rc1160362949@nixpkgs.nixlore.dev>
In-Reply-To: <202089.rc1160168055@nixpkgs.nixlore.dev>
References: <202089@nixpkgs.nixlore.dev> <202089.rc1160168055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202089#discussion_r1160362949
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lssecret/default.nix b/pkgs/misc/lssecret/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "GrantMoyer";
> +    repo = name;
> +    rev = version;
> +    hash = "sha256-KLtxRXySoL9hT/c+O2arVR68ZYz+6Ce72YYCz60yot4=";
> +  };
> +
> +  installPhase = "install -Dsm555 lssecret $out/bin/lssecret";

See https://github.com/NixOS/nixpkgs/issues/65718 for the correct usage of DESTDIR
