From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] UEFI cross: don't overthink it
Date: Thu, 27 Apr 2023 10:57:45 +0000
Message-ID: <228374.c1525476178@nixpkgs.nixlore.dev>
In-Reply-To: <228374@nixpkgs.nixlore.dev>
References: <228374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228374#issuecomment-1525476178
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure that UEFI's calling convention is exactly identical to Windows'? On [ARM it is definitely totally different](https://wiki.osdev.org/UEFI#Calling_Conventions).

I know that [Rust just tells LLVM it's compiling for Windows](https://github.com/rust-lang/rust/pull/56769/files#r241916113), so I was working based on that.  Do you think they're wrong to do that?
