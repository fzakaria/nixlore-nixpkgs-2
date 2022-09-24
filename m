From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change all packages from "name" to "pname"+"version", remove all uses of meta.version and meta.tag
Date: Sat, 24 Sep 2022 09:53:25 +0000
Message-ID: <103997.c1256927627@nixpkgs.nixlore.dev>
In-Reply-To: <103997@nixpkgs.nixlore.dev>
References: <103997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-1256927627
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a specific reason for not using pname+version in font packages?
```
pkgs/data/fonts/cooper-hewitt/default.nix:4:  name = "cooper-hewitt-2014-06-09";
pkgs/data/fonts/nanum-gothic-coding/default.nix:5:  fullName = "NanumGothicCoding-2.5";
pkgs/data/fonts/powerline-fonts/default.nix:4:  name = "powerline-fonts-2018-11-11";
pkgs/data/fonts/ipaexfont/default.nix:4:  name = "ipaexfont-004.01";
pkgs/data/fonts/proggyfonts/default.nix:4:  name = "proggyfonts-0.1";
pkgs/data/fonts/wqy-microhei/default.nix:4:  name = "wqy-microhei-0.2.0-beta";
pkgs/data/fonts/vdrsymbols/default.nix:4:  name = "vdrsymbols-20100612";
pkgs/data/fonts/libre-bodoni/default.nix:4:  name = "libre-bodoni-2.000";
pkgs/data/fonts/oxygenfonts/default.nix:4:  name = "oxygenfonts-20160824";
pkgs/data/fonts/lato/default.nix:4:  name = "lato-2.0";
pkgs/data/fonts/baekmuk-ttf/default.nix:4:  name = "baekmuk-ttf-2.2";
pkgs/data/fonts/myrica/default.nix:4:  name = "myrica-2.011.20160403";
pkgs/data/fonts/libre-franklin/default.nix:4:  name = "libre-franklin-1.014";
pkgs/data/fonts/tai-languages/default.nix:5:  name = "tai-ahom-2015-07-06";
pkgs/data/fonts/freefont-ttf/default.nix:4:  name = "freefont-ttf-20120503";
pkgs/data/fonts/aurulent-sans/default.nix:4:  name = "aurulent-sans-0.1";
pkgs/data/fonts/sampradaya/default.nix:4:  name = "sampradaya-2015-05-26";
pkgs/data/fonts/encode-sans/default.nix:4:  name = "encode-sans-1.002";
pkgs/data/fonts/mro-unicode/default.nix:4:  name = "mro-unicode-2013-05-25";
pkgs/data/fonts/dosis/default.nix:4:  name = "dosis-1.007";
pkgs/data/fonts/undefined-medium/default.nix:4:  name = "undefined-medium-1.0";
pkgs/data/fonts/libre-baskerville/default.nix:4:  name = "libre-baskerville-1.000";
pkgs/data/fonts/libertine/default.nix:4:  name = "linux-libertine-5.3.0";
pkgs/data/fonts/lmodern/default.nix:4:  name = "lmodern-2.005";
pkgs/data/fonts/ubuntu-font-family/default.nix:4:  name = "ubuntu-font-family-0.83";
pkgs/data/fonts/kawkab-mono/default.nix:4:  name = "kawkab-mono-20151015";
pkgs/data/fonts/mph-2b-damase/default.nix:4:  name = "MPH-2B-Damase-2";
pkgs/data/fonts/yanone-kaffeesatz/default.nix:4:  name = "yanone-kaffeesatz-2004";
pkgs/data/fonts/cabin/default.nix:4:  name = "cabin-1.005";
pkgs/data/fonts/ipafont/default.nix:4:  name = "ipafont-003.03";
```

Should I open pull requests to split the "name" of all these packages?
