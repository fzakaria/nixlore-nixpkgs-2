From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.24.4 -> 0.25.0
Date: Wed, 18 May 2022 22:49:41 +0000
Message-ID: <170545.c1130667654@nixpkgs.nixlore.dev>
In-Reply-To: <170545@nixpkgs.nixlore.dev>
References: <170545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170545#issuecomment-1130667654
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe the failure is because the output of 'env' is too long
https://logs.nix.ci/?key=nixos/nixpkgs.170545&attempt_id=a7dcec8e-3d68-4abf-9acc-e6583a4ead1c

https://github.com/kovidgoyal/kitty/blob/1938ba31080db66ef57689301eedc03318decf1b/kitty_tests/ssh.py#L152
