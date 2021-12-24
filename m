From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woeusb-ng: init at 0.2.10
Date: Fri, 24 Dec 2021 16:27:05 +0000
Message-ID: <149382.rc775051011@nixpkgs.nixlore.dev>
In-Reply-To: <149382.rc775039011@nixpkgs.nixlore.dev>
References: <149382@nixpkgs.nixlore.dev> <149382.rc775039011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149382#discussion_r775051011
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/woeusb-ng/default.nix b/pkgs/tools/misc/woeusb-ng/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "WoeUSB";
> +    repo = "WoeUSB-ng";
> +    rev = "v${version}";
> +    sha256 = "sha256-Nsdk3SMRzj1fqLrp5Na5V3rRDMcIReL8uDb8K2GQNWI=";
> +  };
> +
> +  postInstall = ''
> +    # the maintainer suggested splitting the package into two packages, therefore the gui is removed

Yes, a TODO is fine.
