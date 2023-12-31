From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttaenc: init at 3.4.1
Date: Sun, 31 Dec 2023 13:20:57 +0000
Message-ID: <238757.c1872947629@nixpkgs.nixlore.dev>
In-Reply-To: <238757@nixpkgs.nixlore.dev>
References: <238757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238757#issuecomment-1872947629
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh and you should add `badPlatforms = lib.platforms.darwin;` or `broken = stdenv.isDarwin;` to meta depending on if the package has darwin support but is broken or if it is unsupported and thus a bad platform.
