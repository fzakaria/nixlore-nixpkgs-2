From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Tue, 22 Sep 2020 14:02:46 +0000
Message-ID: <91930.c696742627@nixpkgs.nixlore.dev>
In-Reply-To: <91930@nixpkgs.nixlore.dev>
References: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-696742627
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you'll probably want to move to a new version that Julia doesn't support quite soon.

Maybe I don't understand, but why should I move to an LLVM version that julia _doesn't_ support? Also, aren't the `llvm_7` and `llvm_8` versions don't introduce breaking changes between minor releases? We could stick to `llvm_8` since that's what Guix does and I think Julia uses this version as a base too.
