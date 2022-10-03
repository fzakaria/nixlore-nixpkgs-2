From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lisp-modules-new: bring over changes from recent nix-cl
Date: Mon, 03 Oct 2022 05:45:58 +0000
Message-ID: <193754.c1264963783@nixpkgs.nixlore.dev>
In-Reply-To: <193754@nixpkgs.nixlore.dev>
References: <193754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193754#issuecomment-1264963783
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe let's work on the lisp branch here: https://github.com/nuddyco/nixpkgs/

I added the branch you used for this PR to that Hydra so that it is built too by a separate job. See link at
https://hydra.nuddy.co/project/nixpkgs-lisp. I am happy to add more branches as needed, just let me know.

Hydra will poll that branch every 5 minutes for a new build. Currently this setup has one 16-core Zen 3 CPU for builds.
