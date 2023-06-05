From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bkt: init at version 0.6.1
Date: Mon, 05 Jun 2023 21:20:44 +0000
Message-ID: <218803.c1577494854@nixpkgs.nixlore.dev>
In-Reply-To: <218803@nixpkgs.nixlore.dev>
References: <218803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218803#issuecomment-1577494854
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I learned that `mainProgram` need not and should not be specified if it's the same as `pname`.  Thank you, SuperSandro2000!

MangoIV: The `nixfmt` tool automatically formats Nix files, freeing you from ever thinking about formatting concerns.  Editing .nix files haphazardly without thought to formatting and then letting the tool take care of the formatting is a nice experience.  The only minor trouble is that this can introduce spurious whitespace diffs if new files / large changes are not machine-formatted.  Some amount of this churn is fine and normal, but we can try to keep it to a minimum.

--

This PR had two very minor errors.  That's totally fine!  I erred in approving it with these minor errors in it, perhaps.  That's also totally fine.  We both learned a thing.  I think PR threads are a place for getting educated, and that this is a good thing.

MangoIV: You do not need to re-open this PR, or create another PR to address these nitpicks.  Think of them as FYIs, to know for next time, to fix incidentally next time you're editing this file maybe, or to know when reviewing others' PRs.

Every nix package is a working example of how to package a piece of software.  Folks look at / copy from existing package definitions when adding new packages.  In this way, keeping things tidy makes others' future contributions easier & smoother.

MangoIV, SuperSandro2000, Kranzes, dali99, dimo414, geri1701: Thank you all for all of your contributions!
