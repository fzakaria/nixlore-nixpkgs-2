From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 18 Mar 2021 05:54:36 +0000
Message-ID: <105026.c801650472@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-801650472
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#115226 and #114702 are two other things of interest that should fix a bunch of python packages.

#116579 and #116672 unlock numpy, which should add a whole bunch of packages that currently don't evaluate due to missing openblas config for `aarch64-darwin`.
