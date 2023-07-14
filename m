From: "IPlayZed" <IPlayZed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications icon missing and theme broken
Date: Fri, 14 Jul 2023 13:23:23 +0000
Message-ID: <103016.c1635861339@nixpkgs.nixlore.dev>
In-Reply-To: <103016@nixpkgs.nixlore.dev>
References: <103016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103016#issuecomment-1635861339
X-GitHub-Login: IPlayZed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @IPlayZed can you provide which variable is causing this? I'm also suffering with black-text-on-white-background in Dolphin's terminal panel. Konsole is proper white-on-black.

You can find them on [Arch Wiki's Wayland page under Qt envvars](https://wiki.archlinux.org/title/Wayland#Qt). I am pretty sure that if any of them were set it might behave incorrectly, but I might remember incorrectly. Also, it is worth checking if [theming envvars](https://wiki.archlinux.org/title/Uniform_look_for_Qt_and_GTK_applications) were set.
