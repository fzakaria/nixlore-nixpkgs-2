From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxd: disable systemd-oomd to avoid degraded system state
Date: Tue, 29 Nov 2022 13:09:47 +0000
Message-ID: <203591.c1330630712@nixpkgs.nixlore.dev>
In-Reply-To: <203591@nixpkgs.nixlore.dev>
References: <203591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203591#issuecomment-1330630712
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > maybe systemd-oomd should be disabled when systemd.enableUnifiedCgroupHierarchy = false altogether
> 
> Yes, that's what this PR does.

Oh, right, I see what you mean now. Sorry.
