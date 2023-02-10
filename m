From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libva1-minimal on unstable
Date: Fri, 10 Feb 2023 23:46:51 +0000
Message-ID: <215664.c1426500695@nixpkgs.nixlore.dev>
In-Reply-To: <215664@nixpkgs.nixlore.dev>
References: <215664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215664#issuecomment-1426500695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem you are having is unrelated to libva-minimal and probably breaks most other source builds. If you take a look at your build logs you will notice  ``do not know how to unpack source archive /nix/store/rnjfs2snrhqifr5z2337qzjh021x68sv-source``.

For good measure I tried building  ``pkgsi686Linux.libva1-minimal`` which was already cached.
