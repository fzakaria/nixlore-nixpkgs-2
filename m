From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_12: Finalize reorganizing the files
Date: Tue, 27 Apr 2021 03:59:06 +0000
Message-ID: <120506.c827295512@nixpkgs.nixlore.dev>
In-Reply-To: <120506@nixpkgs.nixlore.dev>
References: <120506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120506#issuecomment-827295512
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would much prefer if changes like this were to all the LLVMs. Maybe it's more consistent within LLVM 12, but it's less consistent across versions, and that makes maintenance harder.

(We should try to dedup some things too, which also would prevent drift.)
