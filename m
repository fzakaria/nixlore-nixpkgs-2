From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gperftools: drop an option that seems no longer supported
Date: Tue, 19 Jan 2021 20:23:08 +0000
Message-ID: <109996.c763109004@nixpkgs.nixlore.dev>
In-Reply-To: <109996@nixpkgs.nixlore.dev>
References: <109996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109996#issuecomment-763109004
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm that removing `-Wno-aligned-allocation-unavailable` from `NIX_CFLAGS_COMPILE` fixes the build of `gperftools` on Darwin.
