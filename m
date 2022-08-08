From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: fix tests on darwin
Date: Mon, 08 Aug 2022 22:47:56 +0000
Message-ID: <185634.c1208696682@nixpkgs.nixlore.dev>
In-Reply-To: <185634@nixpkgs.nixlore.dev>
References: <185634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185634#issuecomment-1208696682
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed to use `substituteInPlace`, and now the tests are only skipped on Darwin.
