From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Sun, 26 Feb 2023 20:29:11 +0000
Message-ID: <207135.c1445459402@nixpkgs.nixlore.dev>
In-Reply-To: <207135@nixpkgs.nixlore.dev>
References: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1445459402
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, the issue was: I had forgotten to set the ACL to public-read.

Now fixed, and the links are working. Once you update this PR with the right bootstrap links, I think it can be landed?
