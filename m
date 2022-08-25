From: "voidcontext" <voidcontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: fix tests on darwin
Date: Thu, 25 Aug 2022 09:57:42 +0000
Message-ID: <185634.c1227045186@nixpkgs.nixlore.dev>
In-Reply-To: <185634@nixpkgs.nixlore.dev>
References: <185634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185634#issuecomment-1227045186
X-GitHub-Login: voidcontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing test reported in #182308 was `test_ssh_copy`, that test hasn't been disabled in this PR.
