From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] steam-fhs: remove unecessary symlink
Date: Sat, 02 Apr 2022 17:42:29 +0000
Message-ID: <166773.c1086687859@nixpkgs.nixlore.dev>
In-Reply-To: <166773@nixpkgs.nixlore.dev>
References: <166773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166773#issuecomment-1086687859
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> extraBuildCommands is referenced in line 266 (previously 272), so you should remove it there as well

Unsure, it might still be used by someone downstream to tweak the FHS / Runtime Env
