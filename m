From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetch-kde-qt.sh: use mirrorlist files to get sha256 sums
Date: Thu, 18 Nov 2021 11:07:26 +0000
Message-ID: <141876.c972764575@nixpkgs.nixlore.dev>
In-Reply-To: <141876@nixpkgs.nixlore.dev>
References: <141876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141876#issuecomment-972764575
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> example package?

```
cd nixpkgs/pkgs

grep -r -F -l fetch-kde-qt.sh | grep -v development/libraries/qt- | grep srcs.nix
desktops/plasma-5/srcs.nix
development/libraries/kde-frameworks/srcs.nix
applications/kde/srcs.nix
applications/plasma-mobile/srcs.nix
```
