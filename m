From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen-0_56-kernel: init at 0.56.0
Date: Fri, 26 May 2023 18:46:07 +0000
Message-ID: <233838.c1564789721@nixpkgs.nixlore.dev>
In-Reply-To: <233838@nixpkgs.nixlore.dev>
References: <233838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233838#issuecomment-1564789721
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think so. Back in #179581, we had to do it, because bindgen was built against some ancient clang. Now it's built against 11, which is sufficient for building the kernel.

That's surprising to me, as the default LLVM in Nixpkgs has been 11 since January 2022.  But if it works, that's great!
