From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Sun, 23 Jul 2023 23:32:02 +0000
Message-ID: <244737.c1646988979@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1646988979
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're not here to debate the pros and cons of journald in all contexts. I'm not asking you to switch your systems to journald. I'm telling you we'd get better logs in this particular bug report if journald were used. That matters a lot because right now it's very hard to help with how little info we have, including the fact that you haven't shared almost any of your configuration.
