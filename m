From: "ndrnk" <ndrnk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rxvt-unicode 9.31 gives prompt in the middle of the screen
Date: Thu, 19 Oct 2023 13:37:47 +0000
Message-ID: <241646.c1771008919@nixpkgs.nixlore.dev>
In-Reply-To: <241646@nixpkgs.nixlore.dev>
References: <241646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241646#issuecomment-1771008919
X-GitHub-Login: ndrnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem. Solved by adding `URxvt*geometry: 80x240+0+0` in .**Xresources**. 
(Gentoo Linux, bash, rxvt-unicode, i3wm)

Thanks a lot!
