From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: 4.7.1 -> 4.8.0
Date: Sat, 22 Apr 2023 22:21:29 +0000
Message-ID: <227608.c1518886727@nixpkgs.nixlore.dev>
In-Reply-To: <227608@nixpkgs.nixlore.dev>
References: <227608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227608#issuecomment-1518886727
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It crashes when testing the example webapp with `Segmentation fault (core dumped)`.
> 
> Though even before the webkitgtk update it also didn't work properly.

Looks like a qtwayland issue, it does not crash under xwayland, page does not load though.
