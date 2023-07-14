From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-07-06
Date: Fri, 14 Jul 2023 08:28:11 +0000
Message-ID: <241951.c1635496356@nixpkgs.nixlore.dev>
In-Reply-To: <241951@nixpkgs.nixlore.dev>
References: <241951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241951#issuecomment-1635496356
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there remain no linux issues big enough to block merging.

Darwin seems less clear, as there's more noise, and there's probably also more genuine regressions.  For example, rebuilding stdenv bootstrap tools: https://hydra.nixos.org/build/227102296#tabs-buildsteps
