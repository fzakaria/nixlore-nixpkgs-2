From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waylock: 0.4.2 -> 0.5.0
Date: Sun, 08 Jan 2023 17:11:38 +0000
Message-ID: <209537.c1374883563@nixpkgs.nixlore.dev>
In-Reply-To: <209537@nixpkgs.nixlore.dev>
References: <209537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209537#issuecomment-1374883563
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it hasn't been merged yet, could line 41 be tweaked to address https://github.com/NixOS/nixpkgs/issues/185665?

The general approach taken by many packages right now seem to be to add `-Dcpu=baseline` (although I have some doubts[0]).

[0] - https://github.com/NixOS/nixpkgs/issues/185665#issuecomment-1328295046
