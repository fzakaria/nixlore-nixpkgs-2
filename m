From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Fri, 03 Feb 2023 13:51:09 +0000
Message-ID: <207135.c1415896172@nixpkgs.nixlore.dev>
In-Reply-To: <207135@nixpkgs.nixlore.dev>
References: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1415896172
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**So, is there consensus that we should update the aarch64 bootstrap tarball?**  By that I don't mean to stop improvements to the bootstrapping process itself.  (I'd wait for answers for a few days at least before asking for upload.)

If so, I think I could organize it:
- get Hydra build the tarball with gcc12 (corresponds to a skip of three years)
- redo some basic builds against it (anyone will be able to do that)
- get someone to upload it (I hope we won't get stuck here for too long)
- finally... merge this PR, basically, after refreshing the URL and hash
