From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkhttpd service: chroot option
Date: Tue, 17 Nov 2020 11:45:02 +0000
Message-ID: <103991.c728874049@nixpkgs.nixlore.dev>
In-Reply-To: <103991@nixpkgs.nixlore.dev>
References: <103991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103991#issuecomment-728874049
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given this service already uses `DynamicUser` I'm not sure how much value specifying this option to `darkhttpd` will add. If you instead used `systemd` to achieve the isolation you desire I think that would be more valuable for this service.

Are you familiar with `systemd` sandboxing/isolation options?
