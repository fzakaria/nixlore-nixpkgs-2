From: "greedy" <greedy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: move libxml2 to propagatedBuildInputs
Date: Tue, 29 Jun 2021 14:52:53 +0000
Message-ID: <128586.c870670715@nixpkgs.nixlore.dev>
In-Reply-To: <128586@nixpkgs.nixlore.dev>
References: <128586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128586#issuecomment-870670715
X-GitHub-Login: greedy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Technically speaking there is probably also the option of having llvm-for-static package which propagates the static output of LLVM and the necessary dependencies?

Yes, this seems superior to having a separate derivation for llvm static libraries. The experience for dependent packages is almost the same and it avoids extra builds of LLVM that might end up being built slightly different.
