From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yark: init at 1.2.3
Date: Fri, 20 Jan 2023 03:16:24 +0000
Message-ID: <211269.rc1082076927@nixpkgs.nixlore.dev>
In-Reply-To: <211269.rc1080721633@nixpkgs.nixlore.dev>
References: <211269@nixpkgs.nixlore.dev> <211269.rc1080721633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211269#discussion_r1082076927
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yark/default.nix b/pkgs/development/python-modules/yark/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "sha256-KMnQpEH2Z19Y0jBjqx2rZjmlle2M9bcuDCjDIljQEYY=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    click colorama flask requests yt-dlp
> +  ];
> +
> +  doCheck = false;

Done, thanks.
