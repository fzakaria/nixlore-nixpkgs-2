From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty terminfo
Date: Thu, 14 Sep 2023 15:43:30 +0000
Message-ID: <255121.c1719703463@nixpkgs.nixlore.dev>
In-Reply-To: <255121@nixpkgs.nixlore.dev>
References: <255121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255121#issuecomment-1719703463
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it should work with TERM=xterm-kitty by using the file `/nix/store/...-kitty-0.29.2/lib/kitty/terminfo/x/xterm-kitty`.
What does `echo "$TERMINFO_DIRS"` output?
