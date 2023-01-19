From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xmldiff: 2.4 -> 2.5
Date: Thu, 19 Jan 2023 16:50:37 +0000
Message-ID: <211605.c1397293440@nixpkgs.nixlore.dev>
In-Reply-To: <211605@nixpkgs.nixlore.dev>
References: <211605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211605#issuecomment-1397293440
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 211605` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- checkov

  17 packages built:

- atomic-operator
- crackmapexec
- pip-audit
- python310Packages.cyclonedx-python-lib
- python310Packages.fontmake
- python310Packages.glyphslib
- python310Packages.psrpcore
- python310Packages.pypsrp
- python310Packages.wavedrom
- python310Packages.xmldiff
- python311Packages.cyclonedx-python-lib
- python311Packages.fontmake
- python311Packages.glyphslib
- python311Packages.psrpcore
- python311Packages.pypsrp
- python311Packages.wavedrom
- python311Packages.xmldiff

`checkov` is already failing to build in the same way on master.
