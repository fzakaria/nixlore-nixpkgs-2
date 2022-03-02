From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Wed, 02 Mar 2022 03:03:25 +0000
Message-ID: <161003.c1056105454@nixpkgs.nixlore.dev>
In-Reply-To: <161003@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#issuecomment-1056105454
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uri-canva Thanks for the review! I committed your suggested changes and also added support for 48x48 icons.

Result of `nixpkgs-review pr 161003` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- desktopToDarwinBundle
- element-desktop
- element-desktop-wayland
- python310Packages.icnsutil
- python39Packages.icnsutil
- writeDarwinBundle
