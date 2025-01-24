From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Fri, 24 Jan 2025 12:21:21 +0000
Message-ID: <234651.c2612399895@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-2612399895
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PerchunPak The transition from `overridePythonAttrs` to `overrideAttrs` is at #376372, and `buildPython* (finalAttrs: { ... })` at #271387.

#375921 helps shorten the diffs of the above two PRs. Reviews and feedback are welcome!
