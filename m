From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.importCargoLock: fix [package] section handling
Date: Sat, 29 Apr 2023 19:09:46 +0000
Message-ID: <228928.c1528852835@nixpkgs.nixlore.dev>
In-Reply-To: <228928@nixpkgs.nixlore.dev>
References: <228928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228928#issuecomment-1528852835
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modified the existing test to check for this and similar issues, but I also had to add W503 to the flake8 ignore list, since black and flake8 apparently disagree on this (and I'm deferring to black).
