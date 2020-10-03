From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssm-agent: fix service configuration
Date: Sat, 03 Oct 2020 14:07:33 +0000
Message-ID: <99404.c703109253@nixpkgs.nixlore.dev>
In-Reply-To: <99404@nixpkgs.nixlore.dev>
References: <99404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99404#issuecomment-703109253
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This service is running as `root` and doesn't utilize the `ssm-user` user.

@manveru do you know if this service is supposed to be running as `root`?
