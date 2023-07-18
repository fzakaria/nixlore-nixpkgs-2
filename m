From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `extra-utils` is not allowed to refer to the following paths `util-linux-2.39-mount`
Date: Tue, 18 Jul 2023 12:01:36 +0000
Message-ID: <243820.c1640082337@nixpkgs.nixlore.dev>
In-Reply-To: <243820@nixpkgs.nixlore.dev>
References: <243820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243820#issuecomment-1640082337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And that in turn can't trivially be tested end-to-end because nixos-generate-config doesn't actually support non-legacy zfs mounts...

Maybe we should consider adding them. Using new mounts is rather convenient when the disk needs to be mounted in a live iso.
