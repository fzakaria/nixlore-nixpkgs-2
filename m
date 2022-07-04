From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Embedded target triplets (system, config) are used and interpreted incorrectly
Date: Mon, 04 Jul 2022 02:46:10 +0000
Message-ID: <165836.c1173279393@nixpkgs.nixlore.dev>
In-Reply-To: <165836@nixpkgs.nixlore.dev>
References: <165836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165836#issuecomment-1173279393
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah what we do is more like LLVM triples. I hope we can move away from 3 part to 4 part whenever possible, which helps avoid issues. If there is a 4 part which GNU config doesn't understand, we can submit a patch.
