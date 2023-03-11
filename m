From: "ralismark" <ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscodium juggles command line arguments
Date: Sat, 11 Mar 2023 06:02:59 +0000
Message-ID: <185203.c1464837146@nixpkgs.nixlore.dev>
In-Reply-To: <185203@nixpkgs.nixlore.dev>
References: <185203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185203#issuecomment-1464837146
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I edited the vscodium scripts to have `set -x` and print out what commands are run, and they don't seem to mess with the order of arguments. I also tested with `vscode` and that seems to mess up the argument order in the same way, with --enable-crashpad between --enable-proposed-api and GitHub.vscode-pull-request-github. So I suspect it's an upstream thing in [vscode](https://github.com/microsoft/vscode).
