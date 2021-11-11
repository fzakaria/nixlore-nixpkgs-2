From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetPackage: fix nativeBuildInputs
Date: Thu, 11 Nov 2021 23:18:02 +0000
Message-ID: <145533.c966693150@nixpkgs.nixlore.dev>
In-Reply-To: <145533@nixpkgs.nixlore.dev>
References: <145533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145533#issuecomment-966693150
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still okay for me, in the absence of a way to know if it breaks cross compilation. I would expect mono to be a buildInput too.

This actually fixes cross compilation (if everything up to this would crosscompile and mono works when crosscompiling)
