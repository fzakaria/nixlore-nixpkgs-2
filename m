From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/options: mkPackageOption: document better, add pkgsText and usePname options, refactor
Date: Fri, 06 Oct 2023 01:17:45 +0000
Message-ID: <258866.r1660984499@nixpkgs.nixlore.dev>
In-Reply-To: <258866@nixpkgs.nixlore.dev>
References: <258866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258866#pullrequestreview-1660984499
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is really hard to review like this, separate commits would help. But also I'm not sure about the new parameters, could that be a separate PR from the doc fixes?

Furthermore there are already some tests for this function in https://github.com/NixOS/nixpkgs/blob/e3948974208d4f1f4d77b1a710ff05f2597d451e/lib/tests/modules.sh#L228-L231, please run and extend them as necessary.
