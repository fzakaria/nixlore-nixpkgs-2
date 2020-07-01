From: "svmhdvn" <svmhdvn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.implicit-hie fails to build (test phase)
Date: Wed, 01 Jul 2020 18:04:54 +0000
Message-ID: <91505.c652568061@nixpkgs.nixlore.dev>
In-Reply-To: <91505@nixpkgs.nixlore.dev>
References: <91505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91505#issuecomment-652568061
X-GitHub-Login: svmhdvn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick git bisect shows that this commit fixes it:
https://github.com/NixOS/nixpkgs/commit/af9608d6d133ad9b6de712418db52603bbc8531c

Upstream, the fixes were made to the tests for release 0.1.1.0:
https://github.com/Avi-D-coder/implicit-hie/compare/0.1.0.0...0.1.1.0
