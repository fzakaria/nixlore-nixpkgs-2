From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmbootstrap: 1.50.1->2.0.0
Date: Sun, 29 Oct 2023 18:44:43 +0000
Message-ID: <249574.c1784194320@nixpkgs.nixlore.dev>
In-Reply-To: <249574@nixpkgs.nixlore.dev>
References: <249574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249574#issuecomment-1784194320
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @philipwilk is the new update working for you? Looks like it is failing for me because of `xkbcommon`:
> 
> ```
> xkbcommon: ERROR: failed to add default include path /usr/share/X11/xkb
> ```

When does it say this for you, when you run a specific command or always regardless? 
Imo it's unlikely to be an issue with this package because it doesn't import libxkbcommon (afaik), and it doesn't really make sense for it to be doing so bc it's a cli app so why would it care about some x11 keyboard lib.
