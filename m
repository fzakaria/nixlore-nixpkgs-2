From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions: system-monitor settings UI crashed
Date: Sun, 16 May 2021 17:15:58 +0000
Message-ID: <123260.c841846942@nixpkgs.nixlore.dev>
In-Reply-To: <123260@nixpkgs.nixlore.dev>
References: <123260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123260#issuecomment-841846942
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, this is a known bug:

https://github.com/paradoxxxzero/gnome-shell-system-monitor-applet/pull/621#issuecomment-656788147

We would need to add Clutter to preferences using this method: https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-unwrappable-package-gnome-shell-ext

Or preferably change the extension so that it does not depend on Clutter in preferences.
