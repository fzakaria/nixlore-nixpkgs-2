From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.audiofile failes to compile
Date: Tue, 10 Nov 2020 04:02:52 +0000
Message-ID: <103215.c724435428@nixpkgs.nixlore.dev>
In-Reply-To: <103215@nixpkgs.nixlore.dev>
References: <103215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103215#issuecomment-724435428
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, if I change `libaudiofile/libaudiofile.la`'s `dependency_libs` to point to `libstdc++.a` it all works fine,
