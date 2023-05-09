From: "gaykitty" <gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty fails to launch
Date: Tue, 09 May 2023 19:09:13 +0000
Message-ID: <230218.c1540750672@nixpkgs.nixlore.dev>
In-Reply-To: <230218@nixpkgs.nixlore.dev>
References: <230218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230218#issuecomment-1540750672
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, after some debugging I figured out that setting `hide_window_decorations yes` and `linux_display_server x11` is what causes kitty to hang.
