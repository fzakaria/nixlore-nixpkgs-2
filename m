From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cirq-rigetti: disable outdated test
Date: Tue, 04 Jan 2022 22:23:31 +0000
Message-ID: <153500.c1005215438@nixpkgs.nixlore.dev>
In-Reply-To: <153500@nixpkgs.nixlore.dev>
References: <153500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153500#issuecomment-1005215438
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff why remove the test entirely? IMHO this should've been disabled (i.e. ``disabledTestPaths``). This test only fails with the latest version of httpcore, and it's not that it fails, but that it uses outdated types (for type-checking) in the httpcore library that were removed/refactored.
