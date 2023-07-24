From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: binaries return an empty string for `runtime.GOROOT()`
Date: Mon, 24 Jul 2023 22:25:25 +0000
Message-ID: <224701.c1648707961@nixpkgs.nixlore.dev>
In-Reply-To: <224701@nixpkgs.nixlore.dev>
References: <224701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224701#issuecomment-1648707961
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What resolution do you expect?

trimpath is default and `allowGoReference` removes trimpath for cases where you need GOROOT or other stuff trimpath removes.
Does that still not resolve the issue for `go-licenses`?
