From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Sat, 17 Jul 2021 20:30:15 +0000
Message-ID: <127736.c881956065@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-881956065
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, this whole PR got reverted (for now).  It caused multiple unexpected regressions.  If you want to redo this, I suggest that:
- you pick some good commit from https://hydra.nixos.org/jobset/nixpkgs/trunk/evals and (re-)base the work on that;
- poke someone (probably me) to create a separate Hydra jobset for your branch (say, just x86_64-linux), so we can then better see and solve any regressions _before_ merging this again (Hydra can show diffs);
- ideally also get a bit more review of the code.
