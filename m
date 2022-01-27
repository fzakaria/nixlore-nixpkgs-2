From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox does not take advantage of hardware acceleration even when aviable
Date: Thu, 27 Jan 2022 22:10:41 +0000
Message-ID: <157061.c1023683868@nixpkgs.nixlore.dev>
In-Reply-To: <157061@nixpkgs.nixlore.dev>
References: <157061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157061#issuecomment-1023683868
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bugzilla.mozilla.org/show_bug.cgi?id=1752431

> Which firefox version are you using? What display server are you using? 

Firefox 96 on  plasma wayland, but similar oroblems I've got them even on X11

> Try to confirm that things work with `firefox-bin`, the official Mozilla build.

It seems that on `firefox-bin` there are still dropped frames,
