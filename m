From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zita-resampler: fix build for aarch64
Date: Wed, 10 Nov 2021 03:24:02 +0000
Message-ID: <145259.c964752050@nixpkgs.nixlore.dev>
In-Reply-To: <145259@nixpkgs.nixlore.dev>
References: <145259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145259#issuecomment-964752050
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 145259` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- drumgizmo
- guitarix

  8 packages built:

- ebumeter
- infamousPlugins
- kapitonov-plugins-pack
- xtuner
- zita-ajbridge
- zita-at1
- zita-njbridge
- zita-resampler

Error log (probably better to fix in another PR):
- drumgizmo: http://ix.io/3Eya
- guitarix: http://ix.io/3Eyb

Both seems to fail with SSE errors too it seems.
