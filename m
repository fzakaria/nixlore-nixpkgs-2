From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: 3.1.11 -> 3.4.3
Date: Mon, 03 Jan 2022 13:35:53 +0000
Message-ID: <152702.c1004097270@nixpkgs.nixlore.dev>
In-Reply-To: <152702@nixpkgs.nixlore.dev>
References: <152702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152702#issuecomment-1004097270
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The default cc of aarch64 is gcc9 (x86_64 on is gcc10), which caused the ICE. I switch to gcc10Stdenv and compile it in arm64 Drone CI, it seems the error disappeared.

For reference #108305
