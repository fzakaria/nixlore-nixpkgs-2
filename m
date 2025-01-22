From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Enable PIE by default
Date: Wed, 22 Jan 2025 22:13:42 +0000
Message-ID: <252310.c2608379272@nixpkgs.nixlore.dev>
In-Reply-To: <252310@nixpkgs.nixlore.dev>
References: <252310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252310#issuecomment-2608379272
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option would be to just configure compilers to enable PIE by default rather than injecting `-pie` in our wrappers (and then explicitly disabling it when it’s in `hardeningDisable`). I would prefer we move in that direction in general, but of course it requires more work than this current diff.
