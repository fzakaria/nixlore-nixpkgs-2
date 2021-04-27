From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix https://github.com/NixOS/nixpkgs/issues/117715
Date: Tue, 27 Apr 2021 13:59:32 +0000
Message-ID: <117716.c827629174@nixpkgs.nixlore.dev>
In-Reply-To: <117716@nixpkgs.nixlore.dev>
References: <117716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117716#issuecomment-827629174
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you move the --without-x to the `lib.optionalString stdenv.isDarwin`-guarded string (a few lines below), is this still a placeholder/draft? It loooks OK to me.
