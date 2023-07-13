From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird: 102.13.0 -> 115.0
Date: Thu, 13 Jul 2023 10:23:28 +0000
Message-ID: <242970.c1633972454@nixpkgs.nixlore.dev>
In-Reply-To: <242970@nixpkgs.nixlore.dev>
References: <242970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242970#issuecomment-1633972454
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm somehow against adding these logic to `all-packages.nix`, we'd better handle these wrappings in the `thunderbirdPackages` package set.
