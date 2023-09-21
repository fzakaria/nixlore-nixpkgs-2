From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/sudo: Add support for sudo-rs
Date: Thu, 21 Sep 2023 00:31:18 +0000
Message-ID: <253876.c1728593131@nixpkgs.nixlore.dev>
In-Reply-To: <253876@nixpkgs.nixlore.dev>
References: <253876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253876#issuecomment-1728593131
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly repeating my comment on the diff above to make it easier to find: https://github.com/NixOS/nixpkgs/pull/253876#discussion_r1332303128

This PR, specifically f0107b4, breaks cross-compiled NixOS because it no longer uses `buildPackages` and therefore tries to run host platform `visudo` as build time.
