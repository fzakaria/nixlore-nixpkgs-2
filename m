From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: add powerpc64le bootstrap-files
Date: Sat, 16 Apr 2022 21:24:45 +0000
Message-ID: <168199.c1100756898@nixpkgs.nixlore.dev>
In-Reply-To: <168199@nixpkgs.nixlore.dev>
References: <168199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168199#issuecomment-1100756898
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In any event, this PR contains the URL where it expects to find the tarball; is there a reason why you can't make the tarball appear at that specific URL?

Just for future reference, I have the power to add bootstrap tarballs, but I do not have the power to remove, move, or modify them once they are there.

This is why I quadruple-check everything before uploading, since if I make a mistake, only two other people can undo it, and they are quite busy so that can take weeks to happen.

IOW: I do not upload a bootstrap tarball unless I understand exactly:
1. How it was generated
2. What is in it
3. Where it's going
4. What it's for
