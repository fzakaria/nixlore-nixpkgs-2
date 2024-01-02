From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: add exec format inspection attrs
Date: Tue, 02 Jan 2024 22:12:30 +0000
Message-ID: <146847.c1874628130@nixpkgs.nixlore.dev>
In-Reply-To: <146847@nixpkgs.nixlore.dev>
References: <146847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146847#issuecomment-1874628130
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok rebased to fix conflicts again, will actually merge soon this time.

By now there are a lot of proper exec format checks in nixpkgs so it will be nice to replace the now-common and quite cumbersome `stdenv.hostPlatform.parsed.kernel.execFormat == lib.systems.parse.execFormats.elf` with a simple `stdenv.hostPlatform.isElf`.
