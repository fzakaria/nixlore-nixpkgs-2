From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: include apparmor-utils-bin in the command path
Date: Mon, 26 Jun 2023 19:07:34 +0000
Message-ID: <239970.c1608077482@nixpkgs.nixlore.dev>
In-Reply-To: <239970@nixpkgs.nixlore.dev>
References: <239970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239970#issuecomment-1608077482
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to close this for now as I've found a different way around my problem, and I've been unable to fix this. My digging uncovered that when LXD detects it's running under AppArmor, and subsequently runs commands under `aa-exec`, those commands don't seem to have correct access to library files in the nix store, and therefore fail to run. Not sure how to fix.
