From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 10.2.1 -> 10.2.2
Date: Sat, 19 Nov 2022 18:11:16 +0000
Message-ID: <201918.c1320937903@nixpkgs.nixlore.dev>
In-Reply-To: <201918@nixpkgs.nixlore.dev>
References: <201918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201918#issuecomment-1320937903
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, so just unpinning protoc is not enough, because the protobuf runtime used by ghidra is still 3.17, and it seems like the 3.21 codegen isn't compatible with the 3.17 runtime. So I'll need to revert [this commit]() to push ghidra's protobuf runtime back to 3.21.
