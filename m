From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minecraft-server: systemd unit hardening
Date: Mon, 03 Jan 2022 17:14:07 +0000
Message-ID: <152455.c1004234496@nixpkgs.nixlore.dev>
In-Reply-To: <152455@nixpkgs.nixlore.dev>
References: <152455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152455#issuecomment-1004234496
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the server remains functional with these changes, running with papermc 1.18.1 build 132. I did not test a nixpkgs checkout but only added the changes directly via `systemd.services.minecraft-server.serviceConfig`.

I'd be happy to see this merged.
