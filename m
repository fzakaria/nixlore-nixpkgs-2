From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-actions executable updated itself
Date: Thu, 18 Aug 2022 03:13:11 +0000
Message-ID: <187009.c1218996894@nixpkgs.nixlore.dev>
In-Reply-To: <187009@nixpkgs.nixlore.dev>
References: <187009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187009#issuecomment-1218996894
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is this related to this bug or rather a candidate for a separate bug report?
> 
> Separate bug. I saw this occur here: [#182189 (review)](https://github.com/NixOS/nixpkgs/pull/182189#pullrequestreview-1046678010)
> 
> But I was not able to reproduce it when I dug into it a few days later. I assumed it was a PBKAC with the way I tested it the first time disappointed_relieved
> 
> Edit: just read the rest of the comments, maybe not a separate bug then? I'll dig in more later

Turns out this is a separate issue, or this symptom can appear as a result of more than this self-updating issue.  I experienced this again after updating nix, which included the latest github-runner package updates.  My runner logs show no signs of attempting to self-update.  Strangely this was only experienced with my `x86_64-linux` runners; my `aarch64-linux` runners have no problems, even with identical service configuration.

I'll file an issue for this when I have time to describe it more intelligently then "it no work", if anyone else has time to triage before then please file an issue :smile:
