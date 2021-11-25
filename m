From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inav-configurator: init at 3.0.2
Date: Thu, 25 Nov 2021 14:53:54 +0000
Message-ID: <147367.rc756957724@nixpkgs.nixlore.dev>
In-Reply-To: <147367.patch.5989d544011c@nixpkgs.nixlore.dev>
References: <147367@nixpkgs.nixlore.dev> <147367.patch.5989d544011c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147367#discussion_r756957724
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/inav-configurator/default.nix b/pkgs/applications/science/robotics/inav-configurator/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  src = fetchTarball {
> +    url = "https://github.com/iNavFlight/${pname}/releases/download/${version}/INAV-Configurator_linux64_${version}.tar.gz";
> +    sha256 = "17y8qv9wbyzdsvc1icx2p2fzv0ddkmh5v5nirchk8cadikk1fjgh";
> +  };
> +  icon = fetchurl {
> +    url = "https://raw.githubusercontent.com/iNavFlight/inav-configurator/bf3fc89e6df51ecb83a386cd000eebf16859879e/images/inav_icon_128.png";
> +    sha256 = "1i844dzzc5s5cr4vfpi6k2kdn8jiqq2n6c0fjqvsp4wdidwjahzw";
> +  };

```suggestion
  version = "3.0.2";

  src = fetchTarball {
    url = "https://github.com/iNavFlight/${pname}/releases/download/${version}/INAV-Configurator_linux64_${version}.tar.gz";
    sha256 = "17y8qv9wbyzdsvc1icx2p2fzv0ddkmh5v5nirchk8cadikk1fjgh";
  };

  icon = fetchurl {
    url = "https://raw.githubusercontent.com/iNavFlight/inav-configurator/bf3fc89e6df51ecb83a386cd000eebf16859879e/images/inav_icon_128.png";
    sha256 = "1i844dzzc5s5cr4vfpi6k2kdn8jiqq2n6c0fjqvsp4wdidwjahzw";
  };
```
