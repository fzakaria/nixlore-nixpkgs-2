From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-utils: Merge with / replace ec2-utils
Date: Wed, 27 Jan 2021 17:08:50 +0000
Message-ID: <110930.c768432613@nixpkgs.nixlore.dev>
In-Reply-To: <110930@nixpkgs.nixlore.dev>
References: <110930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110930#issuecomment-768432613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how does that work?

It greps the log for the occurrence of that error. See https://github.com/SuperSandro2000/nixpkgs-review-checks/blob/master/nixpkgs-review-checks#L80 for the exact code.

> Something in nixpkgs seems to move sbin/ contents to bin.

I think because the difference is very blurred in nixpkgs.

> Should we replace the use of sbin generally in installPhase?

I am not sure.
