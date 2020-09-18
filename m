From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCad: Create App Bundle with CMake fails on macOS CoreFoundation RPATH @rpath
Date: Fri, 18 Sep 2020 23:29:50 +0000
Message-ID: <98203.c695127345@nixpkgs.nixlore.dev>
In-Reply-To: <98203@nixpkgs.nixlore.dev>
References: <98203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98203#issuecomment-695127345
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My question now is, how do I fix or work around this? IIRC, nix uses an RPATH to CoreFoundation to be able to switch between pure and impure versions without recompilation? Correct me, if I'm wrong.

Never heard of this. Also, changing RPATH is often done via recompilation anyway. I think, changing `fontconfig` to refer to CoreFoundation by an absolute path would be fine thing to do.
