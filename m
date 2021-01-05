From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meta issue for zoom-us
Date: Tue, 05 Jan 2021 14:24:07 +0000
Message-ID: <107495.c754666214@nixpkgs.nixlore.dev>
In-Reply-To: <107495@nixpkgs.nixlore.dev>
References: <107495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107495#issuecomment-754666214
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting segfaults on most call connections now, have to retry 10-20 times:
```
[  184.860684] QSGRenderThread[12564]: segfault at 8 ip 00007f170e364f2f sp 00007f1571ff9bb0 error 4 in libEGL_mesa.so.0.0.0[7f170e34c000+25000]
```
