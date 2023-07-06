From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-jenkins: 1.7.0 -> 1.8.0
Date: Thu, 06 Jul 2023 11:18:20 +0000
Message-ID: <241872.c1623495712@nixpkgs.nixlore.dev>
In-Reply-To: <241872@nixpkgs.nixlore.dev>
References: <241872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241872#issuecomment-1623495712
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 241872` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

8 packages built:

- jenkins-job-builder (python310Packages.jenkins-job-builder)
- jenkins-job-builder.dist (python310Packages.jenkins-job-builder.dist)
- python310Packages.python-jenkins
- python310Packages.python-jenkins.dist
- python311Packages.jenkins-job-builder
- python311Packages.jenkins-job-builder.dist
- python311Packages.python-jenkins
- python311Packages.python-jenkins.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

jenkins-job-builder.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/v0hbhj0mmhg0h93w85z7wjxb451x9myb-python3.10-jenkins-job-builder-5.0.3-dist' from 'daemon'
When evaluating attribute ‘jenkins-job-builder.dist’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'PyYAML>=3.10.0,<6' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/jenkins-job-builder/default.nix:36:
```
   |
36 |     description = "Jenkins Job Builder is a system for configuring Jenkins jobs using simple YAML files stored in Git";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

jenkins-job-builder:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/nbyz14d8ah8ag4cf7rgw7zsydiy9yh02-python3.10-jenkins-job-builder-5.0.3' from 'daemon'
When evaluating attribute ‘jenkins-job-builder’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'PyYAML>=3.10.0,<6' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/jenkins-job-builder/default.nix:36:
```
   |
36 |     description = "Jenkins Job Builder is a system for configuring Jenkins jobs using simple YAML files stored in Git";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python311Packages.jenkins-job-builder.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/qhrg84m3111kgzqw88sycm8hfn26201w-python3.11-jenkins-job-builder-5.0.3-dist' from 'daemon'
When evaluating attribute ‘python311Packages.jenkins-job-builder.dist’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'PyYAML>=3.10.0,<6' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/jenkins-job-builder/default.nix:36:
```
   |
36 |     description = "Jenkins Job Builder is a system for configuring Jenkins jobs using simple YAML files stored in Git";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python311Packages.jenkins-job-builder:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/p1z4g0hhs31r4psin8wy0i3a82xx1r3q-python3.11-jenkins-job-builder-5.0.3' from 'daemon'
When evaluating attribute ‘python311Packages.jenkins-job-builder’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'PyYAML>=3.10.0,<6' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/jenkins-job-builder/default.nix:36:
```
   |
36 |     description = "Jenkins Job Builder is a system for configuring Jenkins jobs using simple YAML files stored in Git";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
