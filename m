From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.{webcolors,imageio,pydicom}: disable python2, abandoned upstream
Date: Fri, 26 Jun 2020 04:50:58 +0000
Message-ID: <91540.c649963569@nixpkgs.nixlore.dev>
In-Reply-To: <91540@nixpkgs.nixlore.dev>
References: <91540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91540#issuecomment-649963569
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doesn't appear that any applications were removed:
```
$ nix-env -f /home/jon/.cache/nixpkgs-review/pr-91540/nixpkgs -qaP --xml --out-path --show-trace --meta
7 packages removed:
python2.7-actdiag (†0.5.4) python2.7-blockdiag (†1.5.3) python2.7-blockdiagcontrib-cisco (†0.1.8) python2.7-bravado-core (†5.16.1) python2.7-nwdiag (†2.0.0) python2.7-sphinxcontrib-blockdiag (†2.0.0) python2.7-webcolors (†1.11.1)
```
