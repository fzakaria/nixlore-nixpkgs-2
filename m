From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {livesplit-core,redtimer}: init
Date: Fri, 27 Aug 2021 13:06:36 +0000
Message-ID: <135479.rc697425325@nixpkgs.nixlore.dev>
In-Reply-To: <135479.rc695781457@nixpkgs.nixlore.dev>
References: <135479@nixpkgs.nixlore.dev> <135479.rc695781457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135479#discussion_r697425325
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/redtimer/default.nix b/pkgs/tools/misc/redtimer/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    owner = "cout";
> +    repo = pname;
> +    rev = "ab5ac1b527d670bc390456d68f3520cd8bd8e1cc";
> +    sha256 = "1ghlqir088azr65nzbaw2i2g4k417rfx5n8h2c3pywysv2vfxk0y";
> +  };
> +
> +  preConfigure = ''
> +    ln -s ${livesplit-core}/lib/{liblivesplit_core.so,bindings/LiveSplitCore.rb} .

I agree that the expansion can be a bit misleading in this case.
