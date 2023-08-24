From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic: add wrapper scripts that set parameters for backup
Date: Thu, 24 Aug 2023 02:17:45 +0000
Message-ID: <251062.c1690888482@nixpkgs.nixlore.dev>
In-Reply-To: <251062@nixpkgs.nixlore.dev>
References: <251062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251062#issuecomment-1690888482
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initially i was confused about the usecase of the new package, until I saw the changes in the test file.

I think that addition deserves proper Documentation, once as a comment where it is added, and another inside an Option Description (probably the top-level `services.restic.backups`)
