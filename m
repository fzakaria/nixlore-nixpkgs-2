From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: `overridePythonAttrs` should support `final: prev:` style overrides
Date: Mon, 13 Nov 2023 19:40:04 +0000
Message-ID: <258246.c1808912833@nixpkgs.nixlore.dev>
In-Reply-To: <258246@nixpkgs.nixlore.dev>
References: <258246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258246#issuecomment-1808912833
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#234651 addresses this issue with new functions `lib.extendMkDerivation` and `lib.extendMkDerivationModified` to defined build helpers with fixed-point arguments based on existing ones. Please take a look!
