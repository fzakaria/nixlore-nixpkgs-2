From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pyinfra: 3.9.2 -> 3.11.3, add pyinfra-testing
Date: Sun, 16 Aug 2026 17:00:36 +0000
Message-ID: <549338.rc3792286228@nixpkgs.nixlore.dev>
In-Reply-To: <549338.patch.b72663850667@nixpkgs.nixlore.dev>
References: <549338@nixpkgs.nixlore.dev> <549338.patch.b72663850667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549338#discussion_r3792286228
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260816170036.JMSV81aXG4bAsKePikburi9uuecS3xOTBVJPTLnoYSA@z>

> diff --git a/pkgs/development/python-modules/pyinfra/default.nix b/pkgs/development/python-modules/pyinfra/default.nix

Just double checked the linked upstream PR and they have indeed dropped the dependency of `pyinfra-testgen` as it can be seen here: https://github.com/pyinfra-dev/pyinfra/pull/1878/changes#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711R65

The package builds fine without the line, therefore we should remove it 🧹
