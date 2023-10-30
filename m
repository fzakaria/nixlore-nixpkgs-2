From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/microsoft-edge: Reuse chromium tests to add tests for microsoft-edge
Date: Mon, 30 Oct 2023 16:13:21 +0000
Message-ID: <257165.r1704490651@nixpkgs.nixlore.dev>
In-Reply-To: <257165@nixpkgs.nixlore.dev>
References: <257165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257165#pullrequestreview-1704490651
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commented with a few minor nitpicks.

I'd probably move the Edge and Chrome/Chromium tests into a dedicated directory and parametrise on something like a `common.nix`. That way it's less likely that changes to the Chromium test will accidentally break the test for Edge as well.

Ultimately this is for the current Chromium maintainers to decide since I no longer maintain Chromium.
