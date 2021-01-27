From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nb: init at 5.7.8
Date: Wed, 27 Jan 2021 21:47:23 +0000
Message-ID: <110962.rc565657196@nixpkgs.nixlore.dev>
In-Reply-To: <110962.rc565653730@nixpkgs.nixlore.dev>
References: <110962@nixpkgs.nixlore.dev> <110962.rc565653730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110962#discussion_r565657196
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nb/default.nix b/pkgs/applications/misc/nb/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "xwmx";
> +    repo = "nb";
> +    rev = version;
> +    sha256 = "1sw09sgskzsn3dy4ipvl52hwh5k3cwqfhjnm7rmxbzcpfk3jm3sp";
> +  };
> +
> +  buildInputs = [ bash git ];

The script uses git to synchronize your notes. So at runtime, not buildtime.
