From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/google-compute-config: fix module
Date: Fri, 05 Nov 2021 21:34:53 +0000
Message-ID: <144761.c962235746@nixpkgs.nixlore.dev>
In-Reply-To: <144761@nixpkgs.nixlore.dev>
References: <144761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144761#issuecomment-962235746
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> . This is the default recommended style which should be used in most cases

Could you please point me to this Nixpkgs  "recommended style"  guidelines?

>  I don't see any reason to not use it in this package.

https://discourse.nixos.org/t/rec-env-allocation/15926 . Now you do.

> Quoting literal paths does nothing, so it can also be removed

Meaning I'd have to edit that file again and rebase the PR. Meaning spend time on stuff you admit yourself would not lead to any qualitative improvement.

-----------------------------------

I don't understand what you're trying to do here by nitpicking details. This PR makes some technical changes to this module, we did not even discussed yet whether or not this is the way to go for the `google-compute-config` NixOS module.  

What's the point of nitpicking style details when the core of the PR has not been discussed yet? What are you trying to achieve here?

I think reading https://sage.thesharps.us/2014/09/01/the-gentle-art-of-patch-review/ might help.
