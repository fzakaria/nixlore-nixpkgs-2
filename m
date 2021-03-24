From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages set: major upgrades
Date: Wed, 24 Mar 2021 17:26:19 +0000
Message-ID: <117452.c806017325@nixpkgs.nixlore.dev>
In-Reply-To: <117452@nixpkgs.nixlore.dev>
References: <117452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117452#issuecomment-806017325
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PyPI updates are included here, but we now have a significant portion of packages that we fetch from GitHub. Should run `nix-update` over it once as well.

The default update script for buildPythonPackage is able to query github as well.

if you did `./maintainers/scripts/update-python-libraries`, then we should be fine.

EDIT: However, I don't see any github updates
