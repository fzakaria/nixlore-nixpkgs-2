From: "matthewmazzanti" <matthewmazzanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: Fix failing patch for Aarch32
Date: Sun, 21 Mar 2021 01:42:29 +0000
Message-ID: <117051.c803497563@nixpkgs.nixlore.dev>
In-Reply-To: <117051@nixpkgs.nixlore.dev>
References: <117051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117051#issuecomment-803497563
X-GitHub-Login: matthewmazzanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the same file theres a "versionAtLeast" [here](https://github.com/NixOS/nixpkgs/blob/2427f88bb2508b6cf1a84ad62e154d6a64301f16/pkgs/development/libraries/gnutls/default.nix#L49), so I wanted to keep with the flow and maintain the ability to change versions if needed. If it would be more appropriate to just drop the patch, let me know.
