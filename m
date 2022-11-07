From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-parallel lint fails to build
Date: Mon, 07 Nov 2022 16:30:30 +0000
Message-ID: <199994.c1305868884@nixpkgs.nixlore.dev>
In-Reply-To: <199994@nixpkgs.nixlore.dev>
References: <199994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199994#issuecomment-1305868884
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shyim I bisect this and it points to 75bb9aeda42b39a417031d80b47500d8a3b4c640 as the first bad commit.
