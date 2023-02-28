From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2_mixer: 2.0.4 -> 2.6.3
Date: Tue, 28 Feb 2023 18:18:21 +0000
Message-ID: <218646.c1448653598@nixpkgs.nixlore.dev>
In-Reply-To: <218646@nixpkgs.nixlore.dev>
References: <218646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218646#issuecomment-1448653598
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are these packages building in master for Darwin?

I can't build Darwin. =\

(Maybe I should check Hydra.)

I have confirmed these packages build for Linux.

So it is an issue that is only appearing for Darwin.

* eduke32 fails at trunk
  - https://hydra.nixos.org/job/nixpkgs/trunk/eduke32.aarch64-darwin
  - There is upstream Mac support: https://wiki.eduke32.com/wiki/Building_EDuke32_on_macOS
    - Just broken in nixpkgs.
* python310Packages.pygame-gui
  - https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.pygame-gui.aarch64-darwin
* python310Packages.kivy
  - https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.kivy.aarch64-darwin
* nsz
  - depends python310Packages.kivy
  - https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.nsz.aarch64-darwin
