From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cage: 0.1.2.1 -> 0.1.3
Date: Fri, 16 Apr 2021 14:49:05 +0000
Message-ID: <119615.c821230838@nixpkgs.nixlore.dev>
In-Reply-To: <119615@nixpkgs.nixlore.dev>
References: <119615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119615#issuecomment-821230838
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CI test also fails (on both architectures) so it seems reproducible and doesn't only affect your system. Have you tried reproducing the test by running `xterm` manually or via the Cage module? (Unfortunately it could even depend on the kernel/mesa driver.)
