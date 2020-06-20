From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.utc: unbreak
Date: Sat, 20 Jun 2020 02:34:34 +0000
Message-ID: <91103.c646923949@nixpkgs.nixlore.dev>
In-Reply-To: <91103@nixpkgs.nixlore.dev>
References: <91103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91103#issuecomment-646923949
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann Thanks for this PR.

Could you do a couple things:

- Rebase your commit onto the head of the `haskell-updates` branch.  (It looks like an unfortunate timing that right after you sent this, the `haskell-updates` branch was updated).
- Create an issue on the upstream repo asking for a new release to hackage (and put that link right into the nix code below the comment you've already added).

Once you do these two things, I'll be happy to merge this in.
