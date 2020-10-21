From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix kdeconnect
Date: Wed, 21 Oct 2020 19:19:34 +0000
Message-ID: <101272.c713820073@nixpkgs.nixlore.dev>
In-Reply-To: <101272@nixpkgs.nixlore.dev>
References: <101272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101272#issuecomment-713820073
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fixes kdeconnect for me. I don't know if it's the best fix though. 

I just tried `libsForQt514`. It doesn't work either:
```
$ ./result/bin/kdeconnect-app 
Cannot mix incompatible Qt library (version 0x50c07) with this library (version 0x50e02)
Aborted (core dumped)
```
