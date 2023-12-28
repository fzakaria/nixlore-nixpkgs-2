From: "DorZion" <DorZion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emojis do not render in `pango` based apps (Gtk, etc).
Date: Thu, 28 Dec 2023 05:28:09 +0000
Message-ID: <236671.c1870837581@nixpkgs.nixlore.dev>
In-Reply-To: <236671@nixpkgs.nixlore.dev>
References: <236671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236671#issuecomment-1870837581
X-GitHub-Login: DorZion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a similar issue, although font didn't render at all when any emoji package from nixpkgs.
I've tried many things, including removing the default fonts, removing any emoji font from `fonts.packages`, without any luck, I just couldn't get it working.

A workaround I found is to download manually `Noto Color Emoji` from Google Fonts and place it under `$HOME/.local/share/fonts/`.
