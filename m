From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.progressbar2: Fix checkPhase
Date: Fri, 26 Jun 2020 08:16:47 +0000
Message-ID: <91493.c650049445@nixpkgs.nixlore.dev>
In-Reply-To: <91493@nixpkgs.nixlore.dev>
References: <91493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91493#issuecomment-650049445
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` still fails because `truvari` still depends on an older version. See https://github.com/spiralgenetics/truvari/pull/52. Also, `python37Packages.baselines` fails, but because of an unrelated different dependency.
