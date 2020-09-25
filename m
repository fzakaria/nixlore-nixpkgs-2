From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [20.09] Build some KDE Applications with Qt 5.15
Date: Fri, 25 Sep 2020 23:00:55 +0000
Message-ID: <98657.r496905555@nixpkgs.nixlore.dev>
In-Reply-To: <98657@nixpkgs.nixlore.dev>
References: <98657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98657#pullrequestreview-496905555
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

all-packages.nix still needs cantata to be updated:
```
error: while evaluating 'callPackageWith' at /home/jon/.cache/nixpkgs-review/pr-98657/nixpkgs/lib/customisation.nix:117:35, called from /home/jon/.cache/nixpkgs-review/pr-98657/nixpkgs/pkgs/top-level/all-packages.nix:2600:13:
while evaluating 'makeOverridable' at /home/jon/.cache/nixpkgs-review/pr-98657/nixpkgs/lib/customisation.nix:67:24, called from /home/jon/.cache/nixpkgs-review/pr-98657/nixpkgs/lib/customisation.nix:121:8:
anonymous function at /home/jon/.cache/nixpkgs-review/pr-98657/nixpkgs/pkgs/applications/audio/cantata/default.nix:1:1 called with unexpected argument 'vlc', at /home/jon/.cache/nixpkgs-review/pr-98657/nixpkgs/lib/customisation.nix:69:16
```
