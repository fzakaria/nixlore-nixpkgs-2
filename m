From: "dfordivam" <dfordivam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghcjs: fix build
Date: Mon, 01 May 2023 03:29:02 +0000
Message-ID: <228749.c1529307479@nixpkgs.nixlore.dev>
In-Reply-To: <228749@nixpkgs.nixlore.dev>
References: <228749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228749#issuecomment-1529307479
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, the commit 9fc935f2c3ba6 is a revert commit (of e4cd4232a), the other commits on the fork have already been merged upstream. 
Whether this commit should be reverted from upstream is not very clear to me, but I have opened an issue https://github.com/ghcjs/ghcjs/issues/809 
It may be good to patch this single revert commit, and use the upstream branch.
