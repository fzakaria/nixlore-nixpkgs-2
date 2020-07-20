From: "DavidTruby" <DavidTruby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm-binutils links llvm-diff to diff
Date: Mon, 20 Jul 2020 15:20:07 +0000
Message-ID: <93523.c661105655@nixpkgs.nixlore.dev>
In-Reply-To: <93523@nixpkgs.nixlore.dev>
References: <93523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93523#issuecomment-661105655
X-GitHub-Login: DavidTruby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I would propose we just remove that line from each version. The llvm- prefixed binaries are not, in general, drop in replacements for the tools they share names with. In fact I think the only one that is is llvm-cxxfilt and that doesn't even have the same spelling as the tool it replaces when the prefix is removed.
