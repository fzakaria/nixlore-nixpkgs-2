From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: update misleading checkPhase
Date: Sun, 11 Sep 2022 23:31:01 +0000
Message-ID: <188522.c1243067410@nixpkgs.nixlore.dev>
In-Reply-To: <188522@nixpkgs.nixlore.dev>
References: <188522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188522#issuecomment-1243067410
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for delay, been moving house. Looking at `R CMD check` most of what it does isn't important for us (i.e., checking CRAN styles), we just want to test package functionality. I think an explicit hook to deal with the `test/` directory will probably cover most things.
