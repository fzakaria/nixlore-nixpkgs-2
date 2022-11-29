From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamtinkerlaunch: init at 11.11
Date: Tue, 29 Nov 2022 12:36:07 +0000
Message-ID: <200157.rc1034699117@nixpkgs.nixlore.dev>
In-Reply-To: <200157.patch.5a04b35bd33d@nixpkgs.nixlore.dev>
References: <200157@nixpkgs.nixlore.dev> <200157.patch.5a04b35bd33d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200157#discussion_r1034699117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/steamtinkerlaunch/default.nix b/pkgs/tools/games/steamtinkerlaunch/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sonic2kk";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-rWENtgV6spokzkhnmrrzsAQ19dROJ50ofEulU5Jx5IE=";
> +  };
> +
> +  # hardcode PROGCMD because #150841

Links should ideally be absolute
