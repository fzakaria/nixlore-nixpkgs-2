From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rm .github/workflows/pending-*
Date: Mon, 12 Oct 2020 21:31:49 +0000
Message-ID: <100269.c707355817@nixpkgs.nixlore.dev>
In-Reply-To: <100269@nixpkgs.nixlore.dev>
References: <100269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100269#issuecomment-707355817
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > The ofborg builder for darwin is not working currently, so this marks many PRs with a failed state.
> > 
> > 
> > No it does not.
> 
> Here it happens on my PR: #100121

It isn't related to darwin. `GrahamcOfBorg` was called manually before eval finished which caused a conflict between the completed jobs, I've seen this in a couple of PRs and I haven't bothered doing anything about because it won't be an issue once https://github.com/NixOS/ofborg/pull/527 and https://github.com/NixOS/nixpkgs/pull/96707 are merged.

> Here the status was not cleared for no reason (at the moment, the PR is not finished): #98634

Not sure exactly what happened with this one (being closed/reopened without pushing changes may have caused it to glitch) but it wouldn't have happened if we had https://github.com/NixOS/ofborg/pull/527 and https://github.com/NixOS/nixpkgs/pull/96707.
