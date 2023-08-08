From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dt: init at 1.2.3
Date: Tue, 08 Aug 2023 15:53:05 +0000
Message-ID: <247714.c1669878080@nixpkgs.nixlore.dev>
In-Reply-To: <247714@nixpkgs.nixlore.dev>
References: <247714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247714#issuecomment-1669878080
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There's also the option of using zig.setupHook = ./setup-hook.sh, without a passthru.
> 
> This is what I meant by "within the `zig` package"

That's what I assumed, but I think that defining it in the `passthru` will not produce the behavior we depict, but I'm not sure.
