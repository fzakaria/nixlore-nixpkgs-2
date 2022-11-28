From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Mon, 28 Nov 2022 04:21:08 +0000
Message-ID: <201859.c1328520336@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1328520336
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made the following changes:

a) Split off gimp conditional removal of python2 dep into #203395
b) Change the `knownVulnerabilities` text to an EOL reason with more information. (This has been done before; `rg knownVulnerabilities -A 3 | rg -i "(eol|end|life|support)" -C 3` on this repo show several instances) 

So leaving this merge request open as per @vcunat suggestion (https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1324701903):

> Keep creating individual pull requests that free packages of (transitive) python2 dependency, filed against master or staging as appropriate and not waiting for python2 marking. And keep one meta-issue/PR like this one. At some point we should get good enough to really merge marking python2 as insecure (soon, I'd hope).

And @K900 ( https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1328324449 ):

> I think we should deprecate it instead of trying to provide any level of life support. We won't be able to keep up properly anyway. If resholve is the final big blocker, then we can keep it as an implementation detail of resholve.
