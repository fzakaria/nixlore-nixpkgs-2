From: "JoseExposito" <JoseExposito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Extension X11 Gestures hardcodes Touchegg path
Date: Fri, 03 Dec 2021 12:36:04 +0000
Message-ID: <137621.c985484567@nixpkgs.nixlore.dev>
In-Reply-To: <137621@nixpkgs.nixlore.dev>
References: <137621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137621#issuecomment-985484567
X-GitHub-Login: JoseExposito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case you'd need to add `:/run/current-system/sw/share` at the end of `$XDG_CONFIG_DIRS`. However, I'm not sure what's the NixOS way of doing it. I'm sure there is a way to fix this in the package.
