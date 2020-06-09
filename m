From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Silent runtime error due to not finding LLVMPolly.so
Date: Tue, 09 Jun 2020 21:07:46 +0000
Message-ID: <89954.c641575646@nixpkgs.nixlore.dev>
In-Reply-To: <89954@nixpkgs.nixlore.dev>
References: <89954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89954#issuecomment-641575646
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do you build pocl?
I quickly wrote a [package](https://gist.github.com/DieGoldeneEnte/5ff16544bf5b46ba216998e50e835d43), because I had problems with pocl include/library paths without it. Dropping into the shell it works without problems.

Edit 1: I use nixos-unstable, if you use another channel I can also try it there :)
Edit 2: I also tried with the cmake-flags, but they aren't needed with the package :)
