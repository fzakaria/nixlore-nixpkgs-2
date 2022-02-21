From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rbspy: init at 0.11.1
Date: Mon, 21 Feb 2022 10:11:35 +0000
Message-ID: <161209.c1046696366@nixpkgs.nixlore.dev>
In-Reply-To: <161209@nixpkgs.nixlore.dev>
References: <161209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161209#issuecomment-1046696366
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests skipped, because the argparsing test accidentally tries to create directories/files in `$HOME` at runtime (which fails on readonly area).
Maybe something @acj is interested in fixing?
