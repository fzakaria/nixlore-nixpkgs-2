From: "nxg" <nxg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwsafe: extend to Darwin platform
Date: Wed, 09 Feb 2022 08:20:03 +0000
Message-ID: <158727.c1033476209@nixpkgs.nixlore.dev>
In-Reply-To: <158727@nixpkgs.nixlore.dev>
References: <158727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158727#issuecomment-1033476209
X-GitHub-Login: nxg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah – thanks for the explanation.

I've also, as promised, had a chance to run on M1, and this fails (but it looks like you were expecting that).

    % nix-channel --update
    unpacking channels...
    created 1 symlinks in user environment
    % nix-shell -p pwsafe
    error: Package ‘pwsafe-1.14.0’ in /nix/store/dg2x0651qjjlynnfs2997ggd5f71lxgi-nixpkgs-22.05pre352151.18a062b02d6/nixpkgs/pkgs/applications/misc/pwsafe/default.nix:57 is not supported on ‘aarch64-darwin’, refusing to evaluate.
