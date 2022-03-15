From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus: 1.5.24 -> 1.5.26
Date: Tue, 15 Mar 2022 04:17:55 +0000
Message-ID: <164105.c1067547165@nixpkgs.nixlore.dev>
In-Reply-To: <164105@nixpkgs.nixlore.dev>
References: <164105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164105#issuecomment-1067547165
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested again on aaad72a37c15dabe78058ab26a117a0c6dc38946 using VM, ibus (ibus-libpinyin) works on gnome-text-editor (gtk4), notejot (gtk4), pantheon.elemenaty-code (gtk3), libsForQt5.kate (qt5) on GNOME & GNOME on Xorg & XFCE. Tested the same thing with fcitx5 (fcitx5-chinese-addons).

When testing ibus-libpinyin on GTK4 apps, the candidate window position does not seem right for me, but I don't see similar issue on fcitx5 (fcitx5-chinese-addons) so maybe this is a ibus specific issue (not sure).

https://user-images.githubusercontent.com/20080233/158299369-26a56b3c-6793-4f27-af48-d55aa5b0239c.png https://user-images.githubusercontent.com/20080233/158304707-43afecac-e119-4f6c-b797-7d9dc415c42d.png
