From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yalesmartalarmclient: init at 0.3.1
Date: Sat, 20 Feb 2021 15:33:36 +0000
Message-ID: <113791.rc579671236@nixpkgs.nixlore.dev>
In-Reply-To: <113791.rc579669417@nixpkgs.nixlore.dev>
References: <113791@nixpkgs.nixlore.dev> <113791.rc579669417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113791#discussion_r579671236
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yalesmartalarmclient/default.nix b/pkgs/development/python-modules/yalesmartalarmclient/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "yale-smart-alarm-client";
> +    rev = "v${version}";
> +    sha256 = "0fscp9n66h8a8khvjs2rjgm95xsdckpknadnyxqdmhw3hlj0aw6h";
> +  };
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  # Projec has no tests

Thanks, fixed.
