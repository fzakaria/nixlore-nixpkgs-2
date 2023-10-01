From: "Kritnich" <Kritnich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonraker: add useGpiod
Date: Sun, 01 Oct 2023 20:21:29 +0000
Message-ID: <237404.r1651956821@nixpkgs.nixlore.dev>
In-Reply-To: <237404@nixpkgs.nixlore.dev>
References: <237404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237404#pullrequestreview-1651956821
X-GitHub-Login: Kritnich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Code-wise everything is clear. I've built and tested the changes in this PR on a RPi3 and it works as intended, but only with the most recent version of moonraker as mentioned in https://github.com/NixOS/nixpkgs/issues/236834#issuecomment-1605259696.

The only nitpick I have is with the name of the second commit, it should be `nixos/moonraker: add package option` instead of `moonraker: add useGpiod; nixos/moonraker: add package option` to be in line with the general commit message format.
