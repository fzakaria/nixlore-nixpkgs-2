From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] separateDebugInfo: allow any reasonable length of build ID
Date: Mon, 21 Mar 2022 10:44:44 +0000
Message-ID: <146275.c1073743515@nixpkgs.nixlore.dev>
In-Reply-To: <146275@nixpkgs.nixlore.dev>
References: <146275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146275#issuecomment-1073743515
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, 64 bits seems rather insufficient as a unique identifier... I wonder why LLVM went with such short IDs?

Given the birthday paradox, this means we'll only need a few billion binaries (hardly unimaginable given the size of the binary cache) until we can expect collisions.
