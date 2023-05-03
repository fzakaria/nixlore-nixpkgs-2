From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: link failed with musl
Date: Wed, 03 May 2023 18:40:11 +0000
Message-ID: <229583.c1533524739@nixpkgs.nixlore.dev>
In-Reply-To: <229583@nixpkgs.nixlore.dev>
References: <229583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229583#issuecomment-1533524739
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't expect musl as a build input to work in general, because you need a musl toolchain.  Any reason you're not using pkgsMusl?
