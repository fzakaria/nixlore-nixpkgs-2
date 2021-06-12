From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] move linux packages out of all-packages
Date: Sat, 12 Jun 2021 11:29:17 +0000
Message-ID: <123401.c860040435@nixpkgs.nixlore.dev>
In-Reply-To: <123401@nixpkgs.nixlore.dev>
References: <123401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123401#issuecomment-860040435
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, that was a bit messy (I am probably too tired right now). Should be good now I hope.
Given my confusion around 5.11, I just double checked that no kernels or modules got lost or added in the rebase, by comparing the tab completion of `linuxPackages_`  and the output of `lib.attrNames linuxPackages_5_12` in `nix repl` on this branch and master. Nonetheless if I have to rebase this again, whoever merges this pr might want to check again, just to be sure.
