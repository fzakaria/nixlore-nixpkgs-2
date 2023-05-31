From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: build with buildMozillaMach
Date: Wed, 31 May 2023 13:56:22 +0000
Message-ID: <233305.r1453198269@nixpkgs.nixlore.dev>
In-Reply-To: <233305@nixpkgs.nixlore.dev>
References: <233305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233305#pullrequestreview-1453198269
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Since our build configuration is likely different from the normal Tor Browser / Mullvad Browser builds, we should make sure the browser fingerprint doesn't change due to differences in the enabled feature sets.
This website can help us compare fingerprints: https://abrahamjuliot.github.io/creepjs/

I also think we should keep the current `mullvad-browser` package as `mullvad-browser-bin`.

Once my local build finishes, I'll look into these concerns.
