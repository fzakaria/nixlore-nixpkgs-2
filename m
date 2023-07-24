From: "leonklingele" <leonklingele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: binaries return an empty string for `runtime.GOROOT()`
Date: Mon, 24 Jul 2023 21:09:42 +0000
Message-ID: <224701.c1648616368@nixpkgs.nixlore.dev>
In-Reply-To: <224701@nixpkgs.nixlore.dev>
References: <224701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224701#issuecomment-1648616368
X-GitHub-Login: leonklingele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any news on this?

The same issue just struck us again with `go-licenses` which doesn't work at all due to the use of `go/build.Default.GOROOT` here: https://github.com/google/go-licenses/blob/150520fc5b3aaf07a90ff6cc50f7227abda448f8/licenses/library.go#L303
