From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Publii: desktop CMS for creating static websites
Date: Wed, 01 May 2024 13:57:03 +0000
Message-ID: <193461.c2088502572@nixpkgs.nixlore.dev>
In-Reply-To: <193461@nixpkgs.nixlore.dev>
References: <193461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193461#issuecomment-2088502572
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! Forcing chmod 644 on all Publii project files does fix this (e.g. cd ~/Documents/Publii && fd --type f --exec chmod 664 {}). My bet is it's related to Node runtime as it's notoriously clunky as a desktop runtime.

Yes I agree, we debugged quite deep but couldn't find a solution so I guess this workaround will be needed for now - as the app is packaged I'm closing this for now 🙏🏻
