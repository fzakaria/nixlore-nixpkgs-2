From: "c0c0n3" <c0c0n3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't switch to flake config on NixOS 21.11
Date: Wed, 12 Jan 2022 18:32:16 +0000
Message-ID: <154317.c1011336819@nixpkgs.nixlore.dev>
In-Reply-To: <154317@nixpkgs.nixlore.dev>
References: <154317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154317#issuecomment-1011336819
X-GitHub-Login: c0c0n3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kouakitaki your suggestion worked great, thank you soooo much! In retrospect, it makes perfect sense, how could I possibly run a flake command before enabling flakes. D'oh! For the record, I also had to pass the `--impure` flag to make the command in step 6 actually switch to the flake configuration---I'm mentioning it just in case someone else has a similar problem and this GH issue crops up in a Google search.

Anyways, there's basically little docs on how to make NixOS use flakes out there. So maybe it's worth adding a line or two to the NixOS manual to explain how to get a flake-based NixOS going? Just an idea. Meanwhile I'm closing this issue, thanks a stack for your help @kouakitaki!
