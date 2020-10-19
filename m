From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libX11: use the absolute path of libXcursor.so.1
Date: Mon, 19 Oct 2020 12:09:24 +0000
Message-ID: <101064.c712112978@nixpkgs.nixlore.dev>
In-Reply-To: <101064@nixpkgs.nixlore.dev>
References: <101064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101064#issuecomment-712112978
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this actually work for you? IIRC the issue is that `libXcursor` itself depends on `libX11` so it can't be fed as an input / dependency to the latter without forming a cycle and triggering an infinite recursion.
