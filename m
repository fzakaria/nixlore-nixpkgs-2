From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Buildstream (1 and 2)
Date: Tue, 03 Jun 2025 23:34:55 +0000
Message-ID: <248000.c2937725468@nixpkgs.nixlore.dev>
In-Reply-To: <248000@nixpkgs.nixlore.dev>
References: <248000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248000#issuecomment-2937725468
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix it.

https://github.com/NixOS/nixpkgs/pull/413743

I'll try and get this merged ASAP. I hadn't noticed the issue as my
Flakes include Buildbox as a separate input.

On 03.06.2025 04:04, Tom Parker-Shemilt wrote:
>palfrey left a comment (NixOS/nixpkgs#248000)
>
>Trying to run buildstream at the moment gets you `Error instantiating artifact cache: Did not find "buildbox-casd" in PATH`. I had [a buildstream config that included `pkgs.buildbox` in it's `dependencies`](https://github.com/TraceMachina/nativelink/blob/d319fdae798bc4cfbdce2fcf051b7d1b878644d4/tools/buildstream/bst.nix), not `build-inputs` like https://github.com/nixos/nixpkgs/blob/795f16021c135de737825dceebd65cd44a37a7c6/pkgs/by-name/bu/buildstream/package.nix does and that seemed to resolve the problem.
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/issues/248000#issuecomment-2934704963
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>
Best wishes,
--
Dom Rodriguez
