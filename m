From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.{jaxtyping,equinox}: update
Date: Wed, 11 Oct 2023 20:51:17 +0000
Message-ID: <260532.c1758519156@nixpkgs.nixlore.dev>
In-Reply-To: <260532@nixpkgs.nixlore.dev>
References: <260532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260532#issuecomment-1758519156
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the following problem when building `python310Packages.jaxtyping.passthru.tests`:
```
Finished executing pythonRemoveTestsDir
running install tests
no Makefile or custom installCheckPhase, doing nothing
pythonCatchConflictsPhase
/nix/store/q2zpnf017gccs9w9mb0ikdqhkf0k5v82-catch_conflicts.py:1: DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
  import pkg_resources
Found duplicated packages in closure for dependency 'jaxtyping':
  jaxtyping 0.2.23 (/nix/store/kmmqy0r284j5k7db70dinjxrx44kxmsq-python3.10-jaxtyping-0.2.23/lib/python3.10/site-packages)
  jaxtyping 0.2.23 (/nix/store/4l4jcgl3idx2hry5y5i72i16fhspdlir-python3.10-jaxtyping-0.2.23/lib/python3.10/site-packages)

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
```
