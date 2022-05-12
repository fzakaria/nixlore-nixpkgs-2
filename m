From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php81Packages.php-parallel-lint: fix the build
Date: Thu, 12 May 2022 11:43:01 +0000
Message-ID: <172681.r970705364@nixpkgs.nixlore.dev>
In-Reply-To: <172681@nixpkgs.nixlore.dev>
References: <172681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172681#pullrequestreview-970705364
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is something I partially did in https://github.com/NixOS/nixpkgs/pull/158098.

I would give my :+1: if you add the missing hooks in the `installPhase`: `runHook preInstall` and `runHook postInstall`, for both packages.
