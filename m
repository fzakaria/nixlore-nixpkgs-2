From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: fix build on darwin
Date: Mon, 10 May 2021 19:27:09 +0000
Message-ID: <122475.c837196333@nixpkgs.nixlore.dev>
In-Reply-To: <122475@nixpkgs.nixlore.dev>
References: <122475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122475#issuecomment-837196333
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a lotta rebuilds on non-darwin! Maybe instead of checking the platform in the patch itself, use `stdenv.isDarwin` to only include the patch on darwin?
