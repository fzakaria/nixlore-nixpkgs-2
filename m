From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add one line xkb config to add hyper to the keymap
Date: Tue, 20 Jul 2021 06:30:23 +0000
Message-ID: <130594.c883117609@nixpkgs.nixlore.dev>
In-Reply-To: <130594@nixpkgs.nixlore.dev>
References: <130594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130594#issuecomment-883117609
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's expected: unfortunately It's not possible to install an arbitrary layout without at least recompiling these packages: `setxkbmap`, `xkbcomp`, `xorgserver`.

How did you test it? I built a VM with this configuration and pressing right alt in `xev` shows correctly the key is sending `Hyper_R`.
