From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: fix mount replacement in extra-utils
Date: Wed, 19 Jul 2023 12:22:26 +0000
Message-ID: <244033.c1641986003@nixpkgs.nixlore.dev>
In-Reply-To: <244033@nixpkgs.nixlore.dev>
References: <244033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244033#issuecomment-1641986003
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think mine is the more correct solution, since it will work if any other tools that are needed by the initramfs become symlinks. Not sure the approach in this PR provides any value after that?
