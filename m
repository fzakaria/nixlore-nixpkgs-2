From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boehmgc: 8.0.6 -> 8.2.2
Date: Thu, 01 Sep 2022 12:00:13 +0000
Message-ID: <189020.c1234180576@nixpkgs.nixlore.dev>
In-Reply-To: <189020@nixpkgs.nixlore.dev>
References: <189020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189020#issuecomment-1234180576
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The staging branch had a build failure in the aws-sdk-cpp package which is a dependency of the (fresh) nix that would be used by some of the CI tests. Today there's a different failure, in llvm.
These failures don't have boehmgc as a dependency, so this PR did not cause them.
