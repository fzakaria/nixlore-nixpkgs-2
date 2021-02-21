From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_14: set knownVulnerabilities
Date: Sun, 21 Feb 2021 09:35:17 +0000
Message-ID: <113054.c782827482@nixpkgs.nixlore.dev>
In-Reply-To: <113054@nixpkgs.nixlore.dev>
References: <113054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113054#issuecomment-782827482
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also should we move this discussion to the discourse?

Sorry but I'm not on discourse and I won't be joining the discussion if it moves there. 

> Maybe a simpler solution would be to plan for this since we know in advance it will happen (if we more or less know the release schedule for go and nixos).

We can open an issue and ping package maintainers to fix them (triaging this would more work for the `go` maintainers) but what about things that aren't fixed in time?

> By plan for this I mean something like making sure most of the packages depending on go wont break.

Most of the packages didn't break this time. I understand the point you're trying to make but we could fix 99/100 packages and someone will still be unhappy.

> As a side note, if we care about the security of users, then fixing the breakage is still important.

I don't disagree but it still requires someone to do the work.
