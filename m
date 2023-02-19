From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: separateDebugInfo = true
Date: Sun, 19 Feb 2023 17:58:34 +0000
Message-ID: <216864.c1436052516@nixpkgs.nixlore.dev>
In-Reply-To: <216864@nixpkgs.nixlore.dev>
References: <216864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216864#issuecomment-1436052516
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid that the debug information has got stripped away. I saw the strip running during the `fixUp` phase from OfBorg's build log.

Should we use `dontStrip` to prevent stripping as a whole or set `separateDebugInfo = true` and add the `"debug"` output to store the debug information separately?
