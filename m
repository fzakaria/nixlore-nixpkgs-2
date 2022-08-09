From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libproxy: build failure on darwin
Date: Tue, 09 Aug 2022 11:38:54 +0000
Message-ID: <184328.c1209268224@nixpkgs.nixlore.dev>
In-Reply-To: <184328@nixpkgs.nixlore.dev>
References: <184328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184328#issuecomment-1209268224
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks like an upstream bug – the build system should never use functions it is undefining.

And either way, on Darwin, I would expect system JavaScriptCore to be used instead of Duktape.
