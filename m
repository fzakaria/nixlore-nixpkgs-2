From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixbench: init at unstable-2023-04-12
Date: Sat, 13 May 2023 12:32:43 +0000
Message-ID: <231127.c1546641242@nixpkgs.nixlore.dev>
In-Reply-To: <231127@nixpkgs.nixlore.dev>
References: <231127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231127#issuecomment-1546641242
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now most of its functions should work, but I still want to replace a few more commands that doesn't output intended results.

What I still need to do

- [ ] Test basic functionalities on darwin.
- [ ] Replace commands to make system information correct and complete on linux and darwin
- [ ] Consider if I should generate manpages from [USAGE](https://github.com/kdlucas/byte-unixbench/blob/master/UnixBench/USAGE) Because it doesn't have `--help` subcommand
