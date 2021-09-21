From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: unbreak on darwin
Date: Tue, 21 Sep 2021 09:22:33 +0000
Message-ID: <138783.c923796813@nixpkgs.nixlore.dev>
In-Reply-To: <138783@nixpkgs.nixlore.dev>
References: <138783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138783#issuecomment-923796813
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something maybe like the following
`wrapProgram $out/bin/dracket --prefix LD_LIBRARY_PATH : ${xorg.libX11}/lib`
(maybe the dev output should be used, not sure)
