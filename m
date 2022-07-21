From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popcorntime: init at 0.4.9
Date: Thu, 21 Jul 2022 22:10:03 +0000
Message-ID: <168121.c1191983972@nixpkgs.nixlore.dev>
In-Reply-To: <168121@nixpkgs.nixlore.dev>
References: <168121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168121#issuecomment-1191983972
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny apps are sometimes crashing at startup on NixOS because they try to `dlopen` a missing shared library. I use the following script with `strace` to debug this: https://github.com/timjrd/OpenSpace.AppImage/blob/master/broken-dlopen.hs
