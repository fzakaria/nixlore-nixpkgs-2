From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add option to configure systemd service
Date: Sun, 12 Nov 2023 17:43:53 +0000
Message-ID: <252656.c1807193858@nixpkgs.nixlore.dev>
In-Reply-To: <252656@nixpkgs.nixlore.dev>
References: <252656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252656#issuecomment-1807193858
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This can already be set with systemd options

@SuperSandro2000  which options are you referring to? The main motivation of this PR is to not have to rely on the implementation details of how this module generates systemd services, and to add better option discovery

> types.attrs is incredible vague.

This was my mistake, I didn't realize there was a [dedicated `unitConfig`](https://github.com/NixOS/nixpkgs/blob/54da2986be07ad2ffbade0b3cefaf7f0c2553c88/nixos/lib/systemd-unit-options.nix#L310) (I couldn't find it earlier and was mislead by the docs from search.nixos.org)
