From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] persistent-cache-cpp: init at 1.0.5
Date: Mon, 27 Nov 2023 13:20:14 +0000
Message-ID: <259393.c1827821582@nixpkgs.nixlore.dev>
In-Reply-To: <259393@nixpkgs.nixlore.dev>
References: <259393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259393#issuecomment-1827821582
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slightly outdated, [1.0.6 was released](https://gitlab.com/ubports/development/core/lib-cpp/persistent-cache-cpp/-/tags/1.0.6) since this was opened. I'll work on a bump.

> The build seems to produce a `.a` file for static compilation, and not a dynamic `.so`. Is this expected?

Expected insofar that upstream [explicitly builds a static library](https://gitlab.com/ubports/development/core/lib-cpp/persistent-cache-cpp/-/blob/bd3a68d72fc890a88afffecfe4647988bf23dce8/src/core/CMakeLists.txt#L11), and I haven't checked if forcing it to be whatever the stdenv prefers breaks anything further down the line. I can give it a try though.
