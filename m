From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need a way to omit `-isystem` flags from cc-wrapper for development builds
Date: Fri, 09 Sep 2022 15:42:10 +0000
Message-ID: <190163.c1242139389@nixpkgs.nixlore.dev>
In-Reply-To: <190163@nixpkgs.nixlore.dev>
References: <190163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190163#issuecomment-1242139389
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you thinking of cmake suppressing include paths that the compiler knows about? (Which limits the info that gets stored in compile_commands.json.)

I was thinking of me producing a broken CMakeLists.txt that doesn't work without the nixpkgs environment. But the case you mention is also a very useful one!
