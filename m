From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: merge `/bin` into `/usr`
Date: Tue, 09 Aug 2022 13:00:34 +0000
Message-ID: <185040.c1209352111@nixpkgs.nixlore.dev>
In-Reply-To: <185040@nixpkgs.nixlore.dev>
References: <185040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185040#issuecomment-1209352111
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is the right way forward. I wrote a lengthy explanation at https://github.com/systemd/systemd/issues/24191#issuecomment-1209350080, and would rather prefer shipping a downstream systemd patch in nixpkgs that stops showing the confusing taint in the `systemctl status` command. `systemd` in NixOS picks up binaries neither in `/bin` nor in `/usr/bin`, so the warning is pointless.
