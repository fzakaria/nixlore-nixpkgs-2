From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On the NixOS desktop install a default browser?
Date: Mon, 26 Oct 2020 04:21:22 +0000
Message-ID: <101729.c716294449@nixpkgs.nixlore.dev>
In-Reply-To: <101729@nixpkgs.nixlore.dev>
References: <101729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101729#issuecomment-716294449
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think browser is more of a personal choice than something that comes with a DE (though some DEs ship their own browsers). Given that user needs to choose DE when creating their config, they can choose the browser as well (we already include Firefox in the generated configuration template). Additionally, there are really only two choices a “general” user would choose so having this kind of opinionated layer does not seem that useful to me.

The reason we did that for the stores was not to install relevant software, but to not install useless software, which would be installed by default on other distros with working PackageKit integration.

I agree that this kind of opinionated layers (TLP, USBGuard, SANE, CUPS, Bluetooth…) can be useful and we might want to enable them by default for desktops but balancing everything will be hard.
