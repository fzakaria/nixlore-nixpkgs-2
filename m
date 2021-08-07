From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.twisted: 20.3.0 -> 21.7.0
Date: Sat, 07 Aug 2021 10:41:33 +0000
Message-ID: <132900.c894637616@nixpkgs.nixlore.dev>
In-Reply-To: <132900@nixpkgs.nixlore.dev>
References: <132900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132900#issuecomment-894637616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is generally done about this in nixpkgs? Is there a way to diverge the version in python2Packages vs python3Packages?

python2.7 is EOL. If it isn't used by nixops then we can safely disable it for older versions.

> Upstream is working on a fix for this - meejah/txtorcon#351
But also they told me that txtorcon test suite is not typically run with pytest but with trial.

So is the right thing to do to wait for a txtorcon fix to be released, then upgrade txtorcon, then upgrade twisted?

Or just mark it broken for now or pull in the patch. Python packages is so big we can't wait for everything and Twisted seems to be more important.
