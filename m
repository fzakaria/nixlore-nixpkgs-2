From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/rebase.yml: rebase for multiple branches
Date: Fri, 26 Feb 2021 05:42:39 +0000
Message-ID: <110843.c786425585@nixpkgs.nixlore.dev>
In-Reply-To: <110843@nixpkgs.nixlore.dev>
References: <110843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110843#issuecomment-786425585
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see rebasing on HEAD it as an incremental improvement, it's an increase in complexity to address a use case that is already uncomplicated.

While I agree that increasing complexity is definitely something to watch out for, it would be great to be able to do more directly through the github UI.

For instance, in https://github.com/NixOS/nixpkgs/pull/114418#issuecomment-786413882, I tried to use the /rebase command to do a rebase on the same branch, but it failed.  I had to do it through the CLI.

If this would work to do a rebase on the same base branch, then I could have merged in that PR without ever going to the CLI.  This would have been slightly easier for me.
