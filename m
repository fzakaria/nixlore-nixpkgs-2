From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gfal2: init at 2.22.2; gfal2-python: init at 1.12.2; gfal2-util: init at 1.8.1
Date: Wed, 03 Apr 2024 23:36:21 +0000
Message-ID: <200100.c2035809804@nixpkgs.nixlore.dev>
In-Reply-To: <200100@nixpkgs.nixlore.dev>
References: <200100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200100#issuecomment-2035809804
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixup:

Fix unintended shadowing of `previousAttrs.passthtru` in the `overrideAttrs` part of `python3Packages.gfal2-util`.

Fix error: gfal2-util should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set.

Sorry for the loose ends.
