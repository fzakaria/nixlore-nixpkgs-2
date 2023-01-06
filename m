From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/freshrss: fix permissions and add database test
Date: Fri, 06 Jan 2023 13:11:11 +0000
Message-ID: <209254.c1373602218@nixpkgs.nixlore.dev>
In-Reply-To: <209254@nixpkgs.nixlore.dev>
References: <209254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209254#issuecomment-1373602218
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested using sqlite and a custom `cfg.dataDir`, with my own `serviceConfig.ReadWritePaths` settings removed. Seems to be running fine apart from the error messages mentioned in the comment above!
