From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maestral: fix tests
Date: Sat, 30 Jul 2022 23:38:04 +0000
Message-ID: <183963.c1200313335@nixpkgs.nixlore.dev>
In-Reply-To: <183963@nixpkgs.nixlore.dev>
References: <183963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183963#issuecomment-1200313335
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maestral-gui 1.6.3 requires PyQt6 which is not yet available in nixpkgs as far as I'm aware.
The update to 1.6.x was held back before https://github.com/NixOS/nixpkgs/pull/166064 .
Also the maestral and maestral-gui versions should ideally be in sync because they require eachother.
