From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Mon, 24 Jul 2023 01:02:31 +0000
Message-ID: <244737.c1647044411@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1647044411
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe some logs with `rd.systemd.log_level=debug` on the cmdline would help. As described so far, the ordering of systemd events makes absolutely no sense.
