From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.udev.extraHwdb rules that worked on NixOS 20.09 no longer work on 21.05
Date: Sat, 19 Jun 2021 07:56:16 +0000
Message-ID: <127443.c864372320@nixpkgs.nixlore.dev>
In-Reply-To: <127443@nixpkgs.nixlore.dev>
References: <127443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127443#issuecomment-864372320
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the response. However, if possible I would prefer to continue to use a more low-level modification based on hwdb, because I've had bad experiences with higher-level ones (e.g. `xmodmap`) which don't seem to interact well with Chinese/Japanese/Korean input method editor software, for example, and with desktop environments like KDE which have their own management of keyboard layouts in X. Doing these swaps at the udev level ensures that nothing higher level can mess with or even notice the swaps.
