From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Sun, 28 Jul 2024 19:32:57 +0000
Message-ID: <225051.c2254621526@nixpkgs.nixlore.dev>
In-Reply-To: <225051@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#issuecomment-2254621526
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, all. Thank you for being so patient.

Since #234651 is still under discussion, I reimplemented this PR with minimal diffs and no indentation changes to fix the overriding of `goModules`-related attributes. The changes to make `buildGoModule` itself take fixed-point arguments are now excluded from this PR to limit its scope of changes.

@zowoq, are you available to take a look?
