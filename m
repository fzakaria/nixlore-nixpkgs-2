From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitmux: inti at 0.7.10
Date: Mon, 05 Dec 2022 21:19:11 +0000
Message-ID: <154304.c1338180653@nixpkgs.nixlore.dev>
In-Reply-To: <154304@nixpkgs.nixlore.dev>
References: <154304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154304#issuecomment-1338180653
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay. Changes:
-  Changed from `testVersion` input to `testers.testVersion`. Should fix error reported by onny.
-  Rebased onto current `master`.
-  Updated package version to `0.7.10` (latest release).
-  Changed parent directory for the package to `pkgs/applications/version-management/git-and-tools`. 
 
Hopefully the changes are appropriate. No radical change in functionality as far as I am aware.
