From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamtinkerlaunch: init at 11.11
Date: Tue, 08 Nov 2022 12:37:33 +0000
Message-ID: <200157.rc1016579758@nixpkgs.nixlore.dev>
In-Reply-To: <200157.rc1016505912@nixpkgs.nixlore.dev>
References: <200157@nixpkgs.nixlore.dev> <200157.rc1016505912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200157#discussion_r1016579758
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/steamtinkerlaunch/default.nix b/pkgs/tools/games/steamtinkerlaunch/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-rWENtgV6spokzkhnmrrzsAQ19dROJ50ofEulU5Jx5IE=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  PREFIX = "\${out}";

I am very excited to do not do this hack
