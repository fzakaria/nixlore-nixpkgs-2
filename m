From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libucl: init at 0.8.1
Date: Fri, 05 Jun 2020 15:24:53 +0000
Message-ID: <89408.r425395664@nixpkgs.nixlore.dev>
In-Reply-To: <89408@nixpkgs.nixlore.dev>
References: <89408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89408#pullrequestreview-425395664
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This will make your future diff after https://github.com/vstakhov/libucl/issues/203 will be resolved even cleaner.

BTW for extra credit, assuming you are fluent with Nix, you could use an attribute set in the inputs instead of those multiple `enableThis` `disableThat` flags and use https://nixos.org/nixpkgs/manual/#function-library-lib.strings.enableFeature
