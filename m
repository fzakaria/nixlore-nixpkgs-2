From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] separateDebugInfo: allow any reasonable length of build ID
Date: Mon, 21 Mar 2022 11:30:26 +0000
Message-ID: <146275.c1073784615@nixpkgs.nixlore.dev>
In-Reply-To: <146275@nixpkgs.nixlore.dev>
References: <146275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146275#issuecomment-1073784615
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't expect that it's so bad.  Existence of a collision shouldn't cause issues by itself, if the code is written reasonably.  Probability of a collision for a hash _that you need_ should still be fairly low, I think.
