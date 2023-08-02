From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SP800-90B_EntropyAssessment: init at 1.1.6
Date: Wed, 02 Aug 2023 11:50:46 +0000
Message-ID: <246568.c1662068361@nixpkgs.nixlore.dev>
In-Reply-To: <246568@nixpkgs.nixlore.dev>
References: <246568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246568#issuecomment-1662068361
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To compile on aarch64-linux we need this pull-request for libdivsufsort: https://github.com/NixOS/nixpkgs/pull/246588 upstream first.
Otherwise cross-compilation fails.
