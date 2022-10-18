From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-{,bin-}unwrapped: 105.0.3 -> 106.0; firefox-esr-102-unwrapped: 102.3.0esr -> 102.4.0esr
Date: Tue, 18 Oct 2022 09:21:30 +0000
Message-ID: <196406.c1282083175@nixpkgs.nixlore.dev>
In-Reply-To: <196406@nixpkgs.nixlore.dev>
References: <196406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196406#issuecomment-1282083175
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the build regressed on aarch64-linux: https://hydra.nixos.org/build/195736993#tabs-buildsteps  (retried a few times, also once "privately" on the community box)

And as we recently promoted the platform, this is now [blocking](https://hydra.nixos.org/build/195744461) the `nixos-unstable` channel.
