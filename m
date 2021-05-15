From: "blargg" <blargg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (nixos/systemd): Add Persistent for services.
Date: Sat, 15 May 2021 20:33:25 +0000
Message-ID: <123158.c841721204@nixpkgs.nixlore.dev>
In-Reply-To: <123158@nixpkgs.nixlore.dev>
References: <123158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123158#issuecomment-841721204
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some thoughts on this PR. I went with the current pattern of wrapping the option on the service configuration.

I think it could also make sense to let you fully specify systemd.timers.<name>.timerConfig from the service, but this conflicts with the current pattern, and I would need more guidance on how to manage that.
