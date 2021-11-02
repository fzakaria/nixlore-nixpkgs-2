From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI for static builds
Date: Tue, 02 Nov 2021 18:28:16 +0000
Message-ID: <144207.c958020670@nixpkgs.nixlore.dev>
In-Reply-To: <144207@nixpkgs.nixlore.dev>
References: <144207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144207#issuecomment-958020670
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add a `passthru.tests.static = pkgsStatic.openssl` would probably help. At least ofborg would at least error if the build broke.
