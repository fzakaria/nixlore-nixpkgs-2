From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: Allow running multiple netbird networks in parallel
Date: Tue, 23 Jan 2024 16:26:12 +0000
Message-ID: <246055.c1906431377@nixpkgs.nixlore.dev>
In-Reply-To: <246055@nixpkgs.nixlore.dev>
References: <246055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246055#issuecomment-1906431377
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu now that netbird (>= v0.25.4) allow configuring the interface and port of the wireguard tunnel, I think we can revisit this PR.
I also changed it so that we can have multiple netbird tunnels at the same time.
