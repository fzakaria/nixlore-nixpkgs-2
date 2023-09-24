From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Helix package does not include any clipboard library by default
Date: Sun, 24 Sep 2023 10:32:26 +0000
Message-ID: <253049.c1732540938@nixpkgs.nixlore.dev>
In-Reply-To: <253049@nixpkgs.nixlore.dev>
References: <253049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253049#issuecomment-1732540938
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`echo $XDG_SESSION_TYPE` will inform us if we are in Wayland or X11, but if it's about choosing between `wl-copy` and `x-clip`, Helix has hard-coded them based on the display protocol, (I think), so both packages may have to be installed as `buildInput`. For Mac, you're going to have to target their dedicated solution (I don't use Mac, so I have no idea about that).

It does not warn in Helix when you use `:clipboard-yank`, neither does it inform that either of the libraries are installed.
