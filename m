From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Openssl mingw fix
Date: Mon, 26 Apr 2021 21:56:06 +0000
Message-ID: <108170.c827170598@nixpkgs.nixlore.dev>
In-Reply-To: <108170@nixpkgs.nixlore.dev>
References: <108170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108170#issuecomment-827170598
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that this fixed it for me.

When I compile `pkgsStatic.openssl`, the tests fail to build, and I need to add "no-tests" to the `configureFlags`, and then it works. Can we add that in this PR, or should I open a new one after this is merged for "openssl: fix static compile"
