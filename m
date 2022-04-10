From: "podocarp" <podocarp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sioyek: init at 1.1.0
Date: Sun, 10 Apr 2022 10:57:12 +0000
Message-ID: <167023.c1094245370@nixpkgs.nixlore.dev>
In-Reply-To: <167023@nixpkgs.nixlore.dev>
References: <167023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167023#issuecomment-1094245370
X-GitHub-Login: podocarp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the tip about the qmake option! I was trying to recreate it manually which was not optimal. I think the nix way also enabled parallel building because compilation is much faster now.
As for the `/bin` issue I found that the issue has already been opened, ahrm/sioyek#26. I finally figured out the necessary patches to make it nice, now `/bin` only contains the binary.
