From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgba: cleanup derivation
Date: Tue, 04 Apr 2023 13:13:22 +0000
Message-ID: <224531.c1495950782@nixpkgs.nixlore.dev>
In-Reply-To: <224531@nixpkgs.nixlore.dev>
References: <224531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224531#issuecomment-1495950782
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every other similar derivation I've seen uses `libsForQt5.callPackage`, prefers using `rec` rather than `finalAttrs`, and I don't see any reason to use `let` just for renaming the dependencies.
Also, I'm removing `imagemagick` (which does nothing), and replacing `ffmpeg_4` with normal `ffmpeg`, which in my testing doesn't cause any problem.
And finally, alphabetical order.
