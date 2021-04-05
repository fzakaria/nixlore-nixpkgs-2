From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svkbd: init at 0.3
Date: Mon, 05 Apr 2021 23:03:38 +0000
Message-ID: <104147.c813699108@nixpkgs.nixlore.dev>
In-Reply-To: <104147@nixpkgs.nixlore.dev>
References: <104147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104147#issuecomment-813699108
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted in c8870b462514eb27bac22379de26a4a1b7f22589. 

`svkbd` was already added in 2fab56654ba1017ef81695d0c8e83edc55045c7e and that package is even better arguably. Most significantly though having the `svkbd` attribute defined twice in `all-packages.nix` causes a failure at parse time.

Curiously, @SuperSandro2000 even merged both PRs.
