From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Wed, 20 Jan 2021 22:22:48 +0000
Message-ID: <108562.c763989915@nixpkgs.nixlore.dev>
In-Reply-To: <108562@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#issuecomment-763989915
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @KarlJoad In general, I think this PR should have only roughly these commits:
> 
> ```
> octave.pkgs: init
> 
> Add attributes to passthru of octave, add wrap-octave.nix etc.
> ```
> 
> And then:
> 
> ```
> octave.pkgs.symbolic: init at ...
> octave.pkgs.io: init at ...
> ...
> ```
> 
> When you change something in the design of all of `octave.pkgs`, you can commit that with `--fixup` for the first `octave.pkgs: init` commit, [see this](https://blog.sebastian-daschner.com/entries/git-commit-fixup-autosquash). The same goes for any other later change you do with a certain octave package.
> 
> All of the information about how this PR got evolved doesn't have much meaning IMO.

I agree. I value this messy history while working through the major problems (of which there were many) during the initial development. The idea that I've been having in my head since I opened this PR was to clean up the bugs and rework/refactor the code as appropriate during this review phase. Then, as a last step (before it's merged), I would do one very large rebase and clean up the history, into essentially the format you specified.

When you think this PR looks good enough to merge (and once I merge in the `broken = true` packages I fixed), then I'll do the rebase.
