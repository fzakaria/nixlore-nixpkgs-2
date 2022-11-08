From: "gkleen" <gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: Harden systemd service
Date: Tue, 08 Nov 2022 08:51:24 +0000
Message-ID: <162784.c1306848036@nixpkgs.nixlore.dev>
In-Reply-To: <162784@nixpkgs.nixlore.dev>
References: <162784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162784#issuecomment-1306848036
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amarshall, @Ma27  I'm having immediate issues with prometheus being killed for saying `rlimit` – had to remove `~@resources` from `SystemCallFilter`.
