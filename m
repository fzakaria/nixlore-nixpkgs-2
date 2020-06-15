From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-luarocks-packages script changes fetch url
Date: Mon, 15 Jun 2020 21:13:40 +0000
Message-ID: <90532.c644393555@nixpkgs.nixlore.dev>
In-Reply-To: <90532@nixpkgs.nixlore.dev>
References: <90532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90532#issuecomment-644393555
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

answering quickly but the doc https://github.com/NixOS/nixpkgs/pull/55302 got updated recently. the change to use mirror:/// is normal. When adding or updating a module, use `git add -p` to just add what you want.
`Also the luv derivation stops working on my system.` that's too vague. You may want to check out the tracker too for related issues.
