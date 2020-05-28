From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: vendoring doesn't copy C sources
Date: Thu, 28 May 2020 22:00:27 +0000
Message-ID: <89128.c635631133@nixpkgs.nixlore.dev>
In-Reply-To: <89128@nixpkgs.nixlore.dev>
References: <89128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89128#issuecomment-635631133
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am surprised that `go mod vendor` does not handle that. 
I think you can call `modvendor` manually in `https://github.com/NixOS/nixpkgs/pull/86376/files#diff-e52a12f0ff2d93a44ea65f92f17aaac7R18` to copy the C code over.
