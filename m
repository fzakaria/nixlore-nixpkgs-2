From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] gnomeExtensions: Fix the package names
Date: Tue, 22 Jun 2021 12:37:52 +0000
Message-ID: <127784.c865946719@nixpkgs.nixlore.dev>
In-Reply-To: <127784@nixpkgs.nixlore.dev>
References: <127784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127784#issuecomment-865946719
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's better to merge this than to revert the pname normalization. There are already 2 commits that depend on the rename and I think it'll be easier to backport updates this way. Sorry for the breakage!
