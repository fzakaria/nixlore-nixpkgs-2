From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.bindgenHook: use the same clang/libclang as rustc
Date: Tue, 10 Jan 2023 22:41:39 +0000
Message-ID: <207352.c1377990250@nixpkgs.nixlore.dev>
In-Reply-To: <207352@nixpkgs.nixlore.dev>
References: <207352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207352#issuecomment-1377990250
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This reduces the build time closure of rust packages using bindgenHook from two llvms to a single llvm.

(In the future, it'd probably be a good idea to mention this in at least the commit message/PR description, to improve understanding for both reviewers and people looking at the change even after it's merged :)
