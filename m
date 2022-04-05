From: "marcgalois" <marcgalois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After zlib 1.2.12 upgrade, rustc spams '-zlib-1.2.12/lib/libz.so.1: no version information available'
Date: Tue, 05 Apr 2022 19:34:04 +0000
Message-ID: <166957.c1089237500@nixpkgs.nixlore.dev>
In-Reply-To: <166957@nixpkgs.nixlore.dev>
References: <166957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166957#issuecomment-1089237500
X-GitHub-Login: marcgalois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the underlying issue is https://github.com/madler/zlib/issues/617

Applying https://github.com/madler/zlib/commit/05796d3d8d5546cf1b4dfe2cd72ab746afae505d as a patch to zlib seems to resolve the problem.
