From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdrkit: support cross compile
Date: Wed, 04 May 2022 01:09:57 +0000
Message-ID: <171470.c1116845797@nixpkgs.nixlore.dev>
In-Reply-To: <171470@nixpkgs.nixlore.dev>
References: <171470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171470#issuecomment-1116845797
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also deliberately fail the build if it's cross and the hostPlatform is not either x86_64-linux or aarch64-linux
