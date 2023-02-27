From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_13: 2.13.2 -> 2.13.3, nixVersions.nix_2_12: 2.12.0 -> 2.12.1
Date: Mon, 27 Feb 2023 18:54:29 +0000
Message-ID: <218649.c1446880037@nixpkgs.nixlore.dev>
In-Reply-To: <218649@nixpkgs.nixlore.dev>
References: <218649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218649#issuecomment-1446880037
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partial backport is at https://github.com/NixOS/nixpkgs/pull/218664 -- doesn't update the fallback paths or `stable` alias to prevent breaking anything, and adds 2.13.3 (because 2.13 wasn't there before).
