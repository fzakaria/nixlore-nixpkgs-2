From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-backends: fix build on Darwin
Date: Thu, 21 Apr 2022 02:18:46 +0000
Message-ID: <169510.c1104638083@nixpkgs.nixlore.dev>
In-Reply-To: <169510@nixpkgs.nixlore.dev>
References: <169510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169510#issuecomment-1104638083
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 169510` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- libinsane

  2 packages failed to build:

- perl532Packages.ImageSane
- perl534Packages.ImageSane

  3 packages built:

- python310Packages.sane
- python39Packages.sane
- sane-backends
