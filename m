From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cling: update to 0.9
Date: Sat, 15 Apr 2023 23:07:08 +0000
Message-ID: <202114.c1509994984@nixpkgs.nixlore.dev>
In-Reply-To: <202114@nixpkgs.nixlore.dev>
References: <202114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202114#issuecomment-1509994984
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I wondered if this was because of how I made a copy of the include directory in order to patch it. I made a separate branch [here](https://github.com/NixOS/nixpkgs/compare/master...codedownio:nixpkgs:cling-0.9-patched-llvm?expand=1) to try patching LLVM directly (which causes it to be recompiled) and got the same result.

> Perhaps setting a breakpoint at the static initialization there should hint us who brings the second copy of this library.

Sure, I can try that -- could you elaborate on how to go about doing that? I assume you mean using `gdb` but I'm not sure what symbol to use.
