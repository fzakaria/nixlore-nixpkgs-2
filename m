From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchNextcloudApp: rewrite with fetchzip & applyPatches
Date: Mon, 26 Sep 2022 19:21:23 +0000
Message-ID: <193075.c1258507332@nixpkgs.nixlore.dev>
In-Reply-To: <193075@nixpkgs.nixlore.dev>
References: <193075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193075#issuecomment-1258507332
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this will break [nc4nix](https://git.helsinki.tools/helsinki-systems/nc4nix/).

Which isn't really a reason not to merge this, just a note that there is external tooling out there which this PR might break.
I'll just fix nc4nix ahead of switching to 22.11.
