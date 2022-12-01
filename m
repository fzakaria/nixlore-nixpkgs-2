From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Remove Darwin dynamic libraries workaround
Date: Thu, 01 Dec 2022 19:11:11 +0000
Message-ID: <203963.c1334227342@nixpkgs.nixlore.dev>
In-Reply-To: <203963@nixpkgs.nixlore.dev>
References: <203963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203963#issuecomment-1334227342
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer explained out of band that `useMacosReexportHack` (the flag that enables #27536) is not enabled by default, so the superseding fix was actually not in effect.  So it seems more likely that the reason the build succeeded was due to the newer macOS version I tested on
