From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] milkytracker: adopt, 1.03.00 -> 1.04.00
Date: Wed, 05 Jul 2023 14:01:16 +0000
Message-ID: <241669.c1621823133@nixpkgs.nixlore.dev>
In-Reply-To: <241669@nixpkgs.nixlore.dev>
References: <241669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241669#issuecomment-1621823133
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it correct that you have some sort of darwin builder setup?

We have Darwin builders, but

1. So far, the package has only been made available on x86 Linux:
https://github.com/NixOS/nixpkgs/blob/c7a18f89ef1dc423f57f3de9bd5d9355550a5d15/pkgs/applications/audio/milkytracker/default.nix#L38
Adapting it for Darwin is on my TODO list :slightly_smiling_face: 

2. If you're thinking they might be useful for https://github.com/milkytracker/MilkyTracker/issues/315, then I would implore you to first read up on [how Nix works and what makes it different from other solutions](https://nixos.org/manual/nix/stable/).
This is not to say that you *can't* use Nix-built packages for distribution, but we don't tend to build nice, isolated `.app` bundles that you could upload somewhere as-is.
Feel free to mention & link to the project or install instructions for the package though :wink:

> did you have some sort of automated notification setup for new releases?

Your message in https://github.com/milkytracker/MilkyTracker/issues/262#issuecomment-1621406947 notified me of the new release.
