From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olive-editor: 1.2 -> 2023-03-20
Date: Fri, 24 Mar 2023 09:29:29 +0000
Message-ID: <222710.c1482501132@nixpkgs.nixlore.dev>
In-Reply-To: <222710@nixpkgs.nixlore.dev>
References: <222710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222710#issuecomment-1482501132
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no idea why `ofborg-eval-package-list-no-aliases` succeeded here.

I can reproduce it though: `nix-env -qa --json --file . --arg config "{ allowAliases = false; } "` indeed succeeds for me at b5c040af03b. The output does not contain `olive-editor`.
