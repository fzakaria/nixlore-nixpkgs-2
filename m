From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add llvm packages 15
Date: Sat, 28 Jan 2023 02:35:29 +0000
Message-ID: <209536.c1407262964@nixpkgs.nixlore.dev>
In-Reply-To: <209536@nixpkgs.nixlore.dev>
References: <209536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209536#issuecomment-1407262964
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't think lldb is blocking zig
> 
> I thought this PR (#209536) is for LLVM, not Zig.
> 
> > Unless I am wrong what is blocking is test failure in main compiler.
> 
> Which platform and package? I built LLVM on Linux x86_64 and got no test failures.

Yes this PR is only for LLVM. Zig need one PR that add llvm  to be merged. Since you opened a PR for zig I supposed you main interest was to unlock the situation and have one PR merged.

Ah my bad I saw https://github.com/NixOS/nixpkgs/pull/209536#issuecomment-1402361146

if those are fixed upstream then pick what doesn't build sure.
