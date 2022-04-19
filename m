From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starfetch: init at 0.0.2
Date: Tue, 19 Apr 2022 08:34:17 +0000
Message-ID: <167541.rc852755911@nixpkgs.nixlore.dev>
In-Reply-To: <167541.rc851672304@nixpkgs.nixlore.dev>
References: <167541@nixpkgs.nixlore.dev> <167541.rc851672304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167541#discussion_r852755911
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/starfetch/default.nix b/pkgs/tools/misc/starfetch/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "Haruno19";
> +    repo = "starfetch";
> +    rev = version;
> +    sha256 = "sha256-SwPEpulj1zPjr24M/op4IWRt+hvLjCgPNgamTLD7/GA=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace ./src/starfetch.cpp --replace /usr/local/starfetch $out

:shrug: not sure. I haven't even looked deep enough to work out if these resources are static or should be updated etc so I couldn't give an accurate answer
