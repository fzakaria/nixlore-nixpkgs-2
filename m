From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: fix build on Darwin, fix test timeout
Date: Mon, 20 Feb 2023 14:05:55 +0000
Message-ID: <217000.c1437075676@nixpkgs.nixlore.dev>
In-Reply-To: <217000@nixpkgs.nixlore.dev>
References: <217000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217000#issuecomment-1437075676
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the darwin tests don't even evaluate: `The following builds were skipped because they don't evaluate on aarch64-darwin: keepassxc.passthru.tests` (https://github.com/NixOS/nixpkgs/pull/217000/checks?check_run_id=11441322114)

Ofborg reports a false success here.
