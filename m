From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing cursor theme in GNOME
Date: Mon, 17 Jul 2023 03:58:54 +0000
Message-ID: <140505.c1637341617@nixpkgs.nixlore.dev>
In-Reply-To: <140505@nixpkgs.nixlore.dev>
References: <140505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140505#issuecomment-1637341617
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's it! It was set to `breeze_cursors`.

Same. Fixing it was as simple as `dconf reset /org/gnome/desktop/interface/cursor-theme`.
