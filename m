From: "JoseExposito" <JoseExposito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Extension X11 Gestures hardcodes Touchegg path
Date: Fri, 03 Dec 2021 12:10:06 +0000
Message-ID: <137621.c985468482@nixpkgs.nixlore.dev>
In-Reply-To: <137621@nixpkgs.nixlore.dev>
References: <137621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137621#issuecomment-985468482
X-GitHub-Login: JoseExposito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that the `$XDG_CONFIG_DIRS` needs to be set in the package to point to the right path. Not sure if that work is done though, since I'm not a NixOS user...
