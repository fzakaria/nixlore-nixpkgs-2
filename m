From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] darwin/apple-sdk: add parse-sdk
Date: Mon, 10 Aug 2026 12:23:04 +0000
Message-ID: <111658.c5240128269@nixpkgs.nixlore.dev>
In-Reply-To: <111658@nixpkgs.nixlore.dev>
References: <111658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111658#issuecomment-5240128269
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be obsolete after the Darwin SDK rework in #346043. Frameworks are now provided as part of the complete SDK in stdenv, so generating and maintaining individual framework dependency information is no longer necessary.
