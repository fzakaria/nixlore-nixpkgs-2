From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Parsec
Date: Sun, 27 Mar 2022 12:38:16 +0000
Message-ID: <95160.c1079922899@nixpkgs.nixlore.dev>
In-Reply-To: <95160@nixpkgs.nixlore.dev>
References: <95160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95160#issuecomment-1079922899
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just take a quick look on the deb files and in `usr/share/parsec/skel` there is a .so file

This could be the missing piece to make it work.
