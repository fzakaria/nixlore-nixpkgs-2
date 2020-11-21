From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos test-driver fails on master
Date: Sat, 21 Nov 2020 13:16:32 +0000
Message-ID: <104467.c731578210@nixpkgs.nixlore.dev>
In-Reply-To: <104467@nixpkgs.nixlore.dev>
References: <104467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104467#issuecomment-731578210
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I think this is annoying, but we should not make a too big of a deal out of it. Unless this of course becomes a regular thing.

Would not be much of an issue if black was a good fit in the first place — because of variable expansion, there is no good way to reformat a NixOS VM test defined as a Nix string with some variables. This is bad even without upstream bugs.
