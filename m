From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Fri, 30 Apr 2021 06:33:08 +0000
Message-ID: <111487.c829874605@nixpkgs.nixlore.dev>
In-Reply-To: <111487@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#issuecomment-829874605
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would feel a lot better if this had a hydra job associated with it, and we could better capture the regressions.

That being said, the "breaking changes to staging" period hasn't started, so you're still free to merge. If you still feel confident that the changes will have minimal regressions, then I'll take you at your word. I'm more afraid for macos which has llvm as part of their stdenv, and more likely to have regressions that linux with its gccStdenv default
