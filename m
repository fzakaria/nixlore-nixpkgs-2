From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: overwatch 2 - Nvidia X Error: Overflow with BadValue (MIT-SHM).
Date: Thu, 13 Oct 2022 18:43:09 +0000
Message-ID: <195126.c1278032885@nixpkgs.nixlore.dev>
In-Reply-To: <195126@nixpkgs.nixlore.dev>
References: <195126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195126#issuecomment-1278032885
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly `caffe-7.18` still seems to produce `shell32.dll.SHGetDesktopFolder` errors. But i speculate this to be an issue of caffe, rather than an issue of NixOS.

Heard some have success with `wine-tkg-7.18` directly. So `caffe-7.18` may not be needed to run Overwatch 2.
