From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig: missing manpages
Date: Fri, 13 Nov 2020 14:41:59 +0000
Message-ID: <103695.c726802252@nixpkgs.nixlore.dev>
In-Reply-To: <103695@nixpkgs.nixlore.dev>
References: <103695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103695#issuecomment-726802252
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You cannot use env vars written like that in `configureFlags`, you need to use `$(man)` syntax, or better `--mandir=${placeholder "man"}/share/man`.
