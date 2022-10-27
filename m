From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm-ce: 22.2.0 -> 22.3.0
Date: Thu, 27 Oct 2022 10:40:40 +0000
Message-ID: <198033.c1293333146@nixpkgs.nixlore.dev>
In-Reply-To: <198033@nixpkgs.nixlore.dev>
References: <198033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198033#issuecomment-1293333146
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is this breaking change:

> Reduced the GraalVM Native Image installable file size by around 80MB: the [LLVM backend](https://www.graalvm.org/22.3/reference-manual/native-image/LLVMBackend/) is now shipped as a separate native-image-llvm-backend component (no longer shipped by default with native-image).

However I don't think we are using the LLVM backend for anything packaged here in nixpkgs, so we can just ignore it.
