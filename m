From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: small enhancements
Date: Sun, 04 Dec 2022 21:32:49 +0000
Message-ID: <204386.c1336522651@nixpkgs.nixlore.dev>
In-Reply-To: <204386@nixpkgs.nixlore.dev>
References: <204386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204386#issuecomment-1336522651
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've:
 - fulfilled the former TODO for actually testing the behaviour (by adding a restore test),
 - used `--exclude-file` instead of `--exclude` to Once And For All get rid of all potential shell escaping problems in exclude patterns.
