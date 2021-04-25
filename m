From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.detectron2: init at 0.2.1
Date: Sun, 25 Apr 2021 09:27:28 +0000
Message-ID: <120517.rc619783322@nixpkgs.nixlore.dev>
In-Reply-To: <120517.patch.a375929f7269@nixpkgs.nixlore.dev>
References: <120517@nixpkgs.nixlore.dev> <120517.patch.a375929f7269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120517#discussion_r619783322
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/iopath/default.nix b/pkgs/development/python-modules/iopath/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "facebookresearch";
> +    repo = "iopath";
> +    rev = "v${version}";
> +    sha256 = "1v79z6rja4q21na31mzs6ff63as8k6gpssi2d0wpikgzk84xva0l";
> +  };
> +
> +  # A few tests do HTTP. One could disable them individually

Please do that.
