From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Fri, 07 Apr 2023 08:42:04 +0000
Message-ID: <209870.c1500077722@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1500077722
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant just that particular build.  Hundreds of builds depend on it and it regressed in the current `staging-next` iteration (and it sounds possibly related to this PR).

I agree that sieving through regressions generally isn't easy so far, but that's what we're doing all the time on staging-next, and this particular build now appears relatively significant.  (It would be much easier with current tools e.g. if we were continuously close to zero hydra failures on master; also not-always-reproducible failures happen.)
