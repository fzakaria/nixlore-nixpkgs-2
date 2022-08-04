From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Address sanitizer is missing a library on Darwin arm64
Date: Thu, 04 Aug 2022 18:40:07 +0000
Message-ID: <185141.c1205631669@nixpkgs.nixlore.dev>
In-Reply-To: <185141@nixpkgs.nixlore.dev>
References: <185141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185141#issuecomment-1205631669
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream documentation does not claim explicit support for `aarch64-darwin`: https://github.com/google/sanitizers/wiki/AddressSanitizer. I did not find any bug reports on https://github.com/google/sanitizers.
