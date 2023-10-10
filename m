From: "crimeminister" <crimeminister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ecryptfs
Date: Tue, 10 Oct 2023 14:01:39 +0000
Message-ID: <231554.c1755491517@nixpkgs.nixlore.dev>
In-Reply-To: <231554@nixpkgs.nixlore.dev>
References: <231554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231554#issuecomment-1755491517
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ecryptfs-mount-private-wrapped
> 
> @crimeminister Yes, but I fixed it that with PR #190944 which was merged last month (requires setting `programs.ecryptfs.enable = true`, added by that PR).

Thanks for the heads up, and for doing the work to get this fixed. I'll look for this change to land in the next stable iteration.
