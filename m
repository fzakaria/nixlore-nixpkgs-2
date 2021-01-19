From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gperftools: can't be installed in mac OS (blocking mongodb)
Date: Tue, 19 Jan 2021 20:22:18 +0000
Message-ID: <109903.c763108560@nixpkgs.nixlore.dev>
In-Reply-To: <109903@nixpkgs.nixlore.dev>
References: <109903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109903#issuecomment-763108560
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I confirm that removing `-Wno-aligned-allocation-unavailable` from `NIX_CFLAGS_COMPILE` fixes the build of `gperftools` on Darwin.
