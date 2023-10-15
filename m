From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium,ungoogled-chromium,chromedriver: 117.0.5938.149 -> 118.0.5993.70
Date: Sun, 15 Oct 2023 15:37:42 +0000
Message-ID: <260783.c1763426906@nixpkgs.nixlore.dev>
In-Reply-To: <260783@nixpkgs.nixlore.dev>
References: <260783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260783#issuecomment-1763426906
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, the tarball [is too large](https://hydra.nixos.org/build/238056551) for Hydra's current setting.  The limit is 3 GiB.  (compressed single file in this case)

EDIT: and naturally, this failure is blocking the `nixos-unstable` channel.
