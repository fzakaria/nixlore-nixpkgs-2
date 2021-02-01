From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: remove references to dmd-bootstrap
Date: Mon, 01 Feb 2021 22:14:35 +0000
Message-ID: <111525.c771196501@nixpkgs.nixlore.dev>
In-Reply-To: <111525@nixpkgs.nixlore.dev>
References: <111525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111525#issuecomment-771196501
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> source files should not reference the old compiler, do they?

New compiler refers to files in the std library, which are in the bootstrap package. Check https://issues.dlang.org/show_bug.cgi?id=19819 for more info.
