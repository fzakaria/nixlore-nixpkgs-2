From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Qt5 spring cleaning
Date: Wed, 11 Jan 2023 18:15:02 +0000
Message-ID: <210062.c1379296903@nixpkgs.nixlore.dev>
In-Reply-To: <210062@nixpkgs.nixlore.dev>
References: <210062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210062#issuecomment-1379296903
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current status:
- x86_64-linux builds and runs up to Plasma bits
- aarch64-linux builds up to qtbase, rest TBD, but these changes shouldn't affect it much
- Darwin (both flavors) builds up to qttools + qqc2, qtwebengine currently blocked on Mesa, waiting for @winterqt to run-test qttools
