From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libapparmor: Fix build with gnumake 4.3
Date: Thu, 16 Jul 2020 22:07:41 +0000
Message-ID: <93288.c659701063@nixpkgs.nixlore.dev>
In-Reply-To: <93288@nixpkgs.nixlore.dev>
References: <93288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93288#issuecomment-659701063
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Went with the solution mentioned above. The alternative is still possible -- patching `Make.rules` according to the patch mentioned in the original upstream issue -- but this uses the actual merged patch and seems cleaner. `hardened` succeeds.
