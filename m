From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mitmproxy: convert to python3Packages
Date: Wed, 29 Jul 2020 10:16:41 +0000
Message-ID: <93701.c665576259@nixpkgs.nixlore.dev>
In-Reply-To: <93701@nixpkgs.nixlore.dev>
References: <93701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93701#issuecomment-665576259
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is likely the module will break at times because dependencies cannot be met, which can be overridden as an application. In the past dependencies had to be overridden quite often, so I am a bit skeptical to this change. Not blocking it though.
