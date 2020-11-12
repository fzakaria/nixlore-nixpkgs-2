From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: rewrite using fhs-user-env approach
Date: Thu, 12 Nov 2020 03:36:51 +0000
Message-ID: <103156.c725808470@nixpkgs.nixlore.dev>
In-Reply-To: <103156@nixpkgs.nixlore.dev>
References: <103156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103156#issuecomment-725808470
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems antithetical to reproducibility.  Before this change, the binary that runs is the one specified in configuration & verified by hash.  After this change, the binary that runs is whatever the auto-update server last sent, & will change from run to run.

This describes a `tor-browser-bundle-bin`*`-installer`*, not the `tor-browser-bundle-bin`.  If folks find value in having this, great, but please don't replace `tor-browser-bundle-bin` with it.
