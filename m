From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Embedded target triplets (system, config) are used and interpreted incorrectly
Date: Mon, 04 Jul 2022 07:56:33 +0000
Message-ID: <165836.c1173479631@nixpkgs.nixlore.dev>
In-Reply-To: <165836@nixpkgs.nixlore.dev>
References: <165836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165836#issuecomment-1173479631
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a better reference/specification for "LLVM triples"

This is also something I have been asking myself (although to be fair in the case of autoconf the “documentation” is a frightening shell script), but haven't found anything so far. I only found this [lightning talk](https://llvm.org/devmtg/2014-04/PDFs/LightningTalks/2014-3-31_ClangTargetSupport_LighteningTalk.pdf), but sadly the proposed solution hasn't been adopted yet.
