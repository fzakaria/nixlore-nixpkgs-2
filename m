From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: add sysctl to the PATH of tailscaled
Date: Tue, 25 May 2021 21:16:25 +0000
Message-ID: <124429.c848269942@nixpkgs.nixlore.dev>
In-Reply-To: <124429@nixpkgs.nixlore.dev>
References: <124429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124429#issuecomment-848269942
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also this code section might also be affected if somehow `/proc/sys/net/ipv4/ip_forward` and `/proc/sys/net/ipv6/conf/all/forwarding` cannot be read:

https://github.com/tailscale/tailscale/blob/25df067dd0c854eebcd2841b82ad92ebb1d77165/control/controlclient/direct.go#L1113-L1153
