From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: fix target config environment variables on 32-bit ARM
Date: Tue, 29 Sep 2020 19:08:32 +0000
Message-ID: <99066.c700922696@nixpkgs.nixlore.dev>
In-Reply-To: <99066@nixpkgs.nixlore.dev>
References: <99066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99066#issuecomment-700922696
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failure looks like a transient ofborg issue. I'll try to run it again.

@ofborg build buildRustCrateTests pkgsCross.armv7l-hf-multiplatform.buildRustCrateTests
