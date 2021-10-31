From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crabz: fix darwin build
Date: Sun, 31 Oct 2021 05:52:29 +0000
Message-ID: <143861.c955641545@nixpkgs.nixlore.dev>
In-Reply-To: <143861@nixpkgs.nixlore.dev>
References: <143861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143861#issuecomment-955641545
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked a bit, that https://github.com/Elzair/core_affinity_rs crate is 4 years old, with very little updates, that is why it is relying on an outdated framework.
Regarding patching the vendored source, I only know about `cargoPatches` but it's for a different purpose (patching the cargo file). I checked as well if there was no way to influence compilation with a feature flag, but it doesn't seem so.
Sorry I couldn't be of more help.
