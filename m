From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need a way to omit `-isystem` flags from cc-wrapper for development builds
Date: Fri, 09 Sep 2022 05:58:07 +0000
Message-ID: <190163.c1241531219@nixpkgs.nixlore.dev>
In-Reply-To: <190163@nixpkgs.nixlore.dev>
References: <190163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190163#issuecomment-1241531219
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However this has side effects when using stdenv to do software development, e.g. one accidentally produces a build configuration that doesn't incorporate all needed include paths.

Are you thinking of cmake suppressing include paths that the compiler knows about? (Which limits the info that gets stored in compile_commands.json.)
