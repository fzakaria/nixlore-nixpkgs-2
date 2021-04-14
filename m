From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river: init at unstable-2021-04-08
Date: Wed, 14 Apr 2021 05:46:05 +0000
Message-ID: <119387.c819245594@nixpkgs.nixlore.dev>
In-Reply-To: <119387@nixpkgs.nixlore.dev>
References: <119387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119387#issuecomment-819245594
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a `river` entry in the [top-level package list](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix).

```nix
river = callPackage ../applications/window-managers/river { };
```
