From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: paperless-scheduler.service fails to start: Failed to set up mount namespacing
Date: Wed, 04 Oct 2023 13:24:33 +0000
Message-ID: <258823.c1746873787@nixpkgs.nixlore.dev>
In-Reply-To: <258823@nixpkgs.nixlore.dev>
References: <258823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258823#issuecomment-1746873787
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The more invasive fix is to set `serviceConfig.ProtectControlGroups=false`. I actually don't know whether this a regression in systemd or intented. Also there's surely a better fix (maybe with the new systemd option `DelegateSubgroup`?), so what should we do?
