From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] trivial-builders.nix: Add input argument `passthru` to makeSetupHook
Date: Mon, 19 Sep 2022 08:06:00 +0000
Message-ID: <186323.c1250697160@nixpkgs.nixlore.dev>
In-Reply-To: <186323@nixpkgs.nixlore.dev>
References: <186323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186323#issuecomment-1250697160
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Ofborg failure is probably a `wrapGAppsHook.passthru.tests` issue, as this PR should not even change the build process.

Update: `wrapGappsHook.passthru.tests` just build locally on my machine.
