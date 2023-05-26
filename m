From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flyctl hangs on startup when run under github-runner
Date: Fri, 26 May 2023 20:23:02 +0000
Message-ID: <233821.c1564905199@nixpkgs.nixlore.dev>
In-Reply-To: <233821@nixpkgs.nixlore.dev>
References: <233821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233821#issuecomment-1564905199
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some updates: I used `nsenter` to run the programs in the github-runner's namespaces (validated with the diagnostics tool that they're all the same), and could not repro the hang. Next up would be the process environment and mayyyyybeee the file descriptor configuration.
