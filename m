From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.pkgs.{torch,triton}: two copies of llvm in the closure
Date: Thu, 21 Sep 2023 21:39:51 +0000
Message-ID: <256571.c1730338033@nixpkgs.nixlore.dev>
In-Reply-To: <256571@nixpkgs.nixlore.dev>
References: <256571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256571#issuecomment-1730338033
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC triton requires its own patched version of llvm, but weird that we'd have two different patched versions somehow 🤔
