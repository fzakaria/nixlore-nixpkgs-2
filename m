From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: limit CPU load to $NIX_BUILD_CORES
Date: Wed, 25 Jan 2023 11:16:01 +0000
Message-ID: <212577.c1403452066@nixpkgs.nixlore.dev>
In-Reply-To: <212577@nixpkgs.nixlore.dev>
References: <212577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212577#issuecomment-1403452066
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Limiting CPU load is a good idea in theory, but it has been causing numerous issues in practice: https://github.com/NixOS/nixpkgs/pull/192447
