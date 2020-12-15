From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove wrapper scripts from musl causing a glibc dependency
Date: Tue, 15 Dec 2020 09:46:33 +0000
Message-ID: <106940.c745175074@nixpkgs.nixlore.dev>
In-Reply-To: <106940@nixpkgs.nixlore.dev>
References: <106940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106940#issuecomment-745175074
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about moving them to a separate output, such as `bin`? Then they'll still be available if needed but will typically be excluded from dependers' closures.
