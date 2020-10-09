From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-controller: fix missing icons (librsvg)
Date: Fri, 09 Oct 2020 15:24:06 +0000
Message-ID: <98116.c706245678@nixpkgs.nixlore.dev>
In-Reply-To: <98116@nixpkgs.nixlore.dev>
References: <98116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98116#issuecomment-706245678
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj No it's not working anymore. But at the time I did the patch it was working: I tested the exact same build with and without this line and it fixed the issue. Sorry to have submitted a wrong patch :(.

At the same time I also wrapped sc-controller's AppImage (which was not trivial), and it's still working fine. Here is the package if it can help: 
[sc-controller-bin.tar.gz](https://github.com/NixOS/nixpkgs/files/5355884/sc-controller-bin.tar.gz)
