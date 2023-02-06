From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mycli build failes on automated tests
Date: Mon, 06 Feb 2023 10:19:09 +0000
Message-ID: <211415.c1418841956@nixpkgs.nixlore.dev>
In-Reply-To: <211415@nixpkgs.nixlore.dev>
References: <211415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211415#issuecomment-1418841956
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling problematic tests is perfectly valid in nixpkgs, so I vote for option 3.  Since this is due to a bug, rather than the test being impossible to run in the nix builder sandbox, I would also add a comment referencing the upstream bug, with a note to re-enable the test when the nix package is updated to an upstream version that has a fix.
