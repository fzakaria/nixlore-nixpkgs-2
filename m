From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visidata on macOS fails from ftpfs.py test
Date: Fri, 16 Oct 2020 09:11:15 +0000
Message-ID: <100595.c709927201@nixpkgs.nixlore.dev>
In-Reply-To: <100595@nixpkgs.nixlore.dev>
References: <100595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100595#issuecomment-709927201
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fs` is an optional dependency of `fonttools`, an optional dependency of `visidata`

I guess you could make `fs` dependency of `fonttools` conditional on the platform not being `x86_64-darwin`.
