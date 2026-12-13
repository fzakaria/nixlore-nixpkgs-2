From: "levonk" <levonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prnsd: init at 0.3.8
Date: Sun, 13 Dec 2026 20:11:17 +0000
Message-ID: <598453.c7679520247@nixpkgs.nixlore.dev>
In-Reply-To: <598453@nixpkgs.nixlore.dev>
References: <598453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598453#issuecomment-7679520247
X-GitHub-Login: levonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213201117.zku5SHyUTmsa5djRcEYLl9EXV0fHC34M4b8fwKeNwHE@z>

Rebased onto current master (`95298fe40cd`). The only conflict was the expected maintainer-list adjacency; resolved as the same 5-line insertion. No outstanding reviewer feedback to incorporate.

Revalidated after the rebase against current master's toolchain (rustc 1.99.1) on aarch64-darwin: full build, 231 upstream tests passed, `versionCheckHook` on `prnsd --version`. Previous ofborg eval was green on x86_64-linux, aarch64-linux, and aarch64-darwin; fresh eval/builds are running on this push.

I've reviewed these changes as the responsible human maintainer per the automation/AI policy and am marking this ready for review.
