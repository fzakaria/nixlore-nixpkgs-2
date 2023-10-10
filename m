From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustdesk: can not display any CJK characters on GNOME wayland
Date: Tue, 10 Oct 2023 17:27:08 +0000
Message-ID: <259890.c1755915094@nixpkgs.nixlore.dev>
In-Reply-To: <259890@nixpkgs.nixlore.dev>
References: <259890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259890#issuecomment-1755915094
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried it on Hyprland with `LC_ALL=ja_JP.UTF-8 NIXPKGS_ALLOW_UNFREE=1 nix run nixpkgs#rustdesk --impure` and it seems to work correctly (with a warning about falling back to the `C` locale, which may be related). Does rustdesk give any information when running from the terminal?

![rustdesk_japanese](https://github.com/NixOS/nixpkgs/assets/17183803/4212e4d0-e846-4617-aebf-86cf5ee8ced1)

I had `noto-fonts-cjk` installed in my system, if I remove it I get the same results as you. (I assume this is not the issue but I will mention it just in case)
