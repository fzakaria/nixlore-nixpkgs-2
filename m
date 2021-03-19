From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM 12
Date: Fri, 19 Mar 2021 19:00:21 +0000
Message-ID: <116629.c803046574@nixpkgs.nixlore.dev>
In-Reply-To: <116629@nixpkgs.nixlore.dev>
References: <116629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116629#issuecomment-803046574
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built `clang_13` (from llvm master, simple replacing `fetch`with fetchFromGitHub and removing some lines in `postUnpack`) and it builds Chromium 91
