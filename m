From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.anthropic: 0.2.10 -> 0.3.6
Date: Thu, 20 Jul 2023 03:50:21 +0000
Message-ID: <244377.c1643071365@nixpkgs.nixlore.dev>
In-Reply-To: <244377@nixpkgs.nixlore.dev>
References: <244377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244377#issuecomment-1643071365
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eagle eye
I'll try to enable the checkPhase later.

Feel free to ignore the upper bound.
I'll mark it as `broken = versionAtLeast pydantic.version "2"`.
