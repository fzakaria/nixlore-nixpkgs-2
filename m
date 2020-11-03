From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Lean] incomplete derivation
Date: Tue, 03 Nov 2020 22:10:10 +0000
Message-ID: <102647.c721400382@nixpkgs.nixlore.dev>
In-Reply-To: <102647@nixpkgs.nixlore.dev>
References: <102647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102647#issuecomment-721400382
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turned out that compiling standard_lib was included in tests. Adding `doCheck = true;` should fix the issue.
