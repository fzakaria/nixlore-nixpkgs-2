From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: don't run tests when cross compiling
Date: Thu, 11 Nov 2021 12:01:13 +0000
Message-ID: <145304.c966245823@nixpkgs.nixlore.dev>
In-Reply-To: <145304@nixpkgs.nixlore.dev>
References: <145304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145304#issuecomment-966245823
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault did this actually fix cross-compiling for you?  I get the same build failure before and after this change (at 28e5327e96bca1f62f9b78963220d5019a74fffe) when cross-compiling from x86_64-linux to aarch64-linux.
