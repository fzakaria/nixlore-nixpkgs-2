From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipewire: 0.3.25 -> 0.3.26
Date: Tue, 27 Apr 2021 16:53:38 +0000
Message-ID: <120833.c827758892@nixpkgs.nixlore.dev>
In-Reply-To: <120833@nixpkgs.nixlore.dev>
References: <120833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120833#issuecomment-827758892
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jansol Well, the `installedTests` test should show this, right? It enables a "fully featured" pipewire config and runs the test suite - if the default config is severely broken, it should fail. However, the update script should make sure this doesn't happen as often or at all going forward.
