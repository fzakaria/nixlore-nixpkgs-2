From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] botocore, boto3, awscli updates
Date: Sun, 14 Feb 2021 02:30:24 +0000
Message-ID: <113071.c778711125@nixpkgs.nixlore.dev>
In-Reply-To: <113071@nixpkgs.nixlore.dev>
References: <113071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113071#issuecomment-778711125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113071` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages built:

- awscli
- python38Packages.boto3
- python38Packages.botocore

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python38Packages.boto3:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'docutils>=0.10,<0.16' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

also the lib directory of awscli is 24.66 MB big. We could maybe output split it.
