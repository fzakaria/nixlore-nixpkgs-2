From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] haskellPackages: update stackage and hackage
Date: Sun, 14 Nov 2021 20:10:32 +0000
Message-ID: <145582.c968355499@nixpkgs.nixlore.dev>
In-Reply-To: <145582@nixpkgs.nixlore.dev>
References: <145582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145582#issuecomment-968355499
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`neuron`, `neuron-notes` and `reflex-dom` seem to fail because a dependency job was killed, should be fixed by a restart. hls failed in a seemingly flaky way, restarted as well.
