From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_git.llvm: run the tests on macOS
Date: Tue, 21 Mar 2023 22:25:04 +0000
Message-ID: <222220.c1478676147@nixpkgs.nixlore.dev>
In-Reply-To: <222220@nixpkgs.nixlore.dev>
References: <222220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222220#issuecomment-1478676147
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it seems like a upstream bug to not skip the test on this platform.

Do you know why it might work on LLVM 15, where we already run the tests?  Maybe there's some upstream change, or maybe we're doing something different in the remaining delta?
