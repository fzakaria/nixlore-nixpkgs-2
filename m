From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: deunify clang/gcc handling of `-B` flag
Date: Fri, 14 Apr 2023 06:06:33 +0000
Message-ID: <225846.c1507968962@nixpkgs.nixlore.dev>
In-Reply-To: <225846@nixpkgs.nixlore.dev>
References: <225846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225846#issuecomment-1507968962
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reverting [d0bb9ed](https://github.com/NixOS/nixpkgs/commit/d0bb9ed674a258ef8bd6a787d8d1ad0f2164cfdd) caused `rocm-thunk` to fail with the same error again.

@matthewpi thank you for checking this.  And for spending two days of builder time on it.  This was my mistake, I should not have reverted that commit.

> Yes all of them. I'm not sure if the `rocm-thunk` one is related to this PR.

@vcunat, sorry for not looking at this more closely.

I have dropped the revert from this PR.
