From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poco: propagate dependencies imported by CMake scripts
Date: Thu, 17 Sep 2020 23:56:09 +0000
Message-ID: <98186.c694562089@nixpkgs.nixlore.dev>
In-Reply-To: <98186@nixpkgs.nixlore.dev>
References: <98186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98186#issuecomment-694562089
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually this is broken. I assumed it worked because clickhouse worked, but I tried another out of tree package and it failed because for some unfathomable reason poco doesn't use GNUInstallDirs.
