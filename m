From: "juliosueiras" <juliosueiras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UE5 (Unreal Engine 5 Game Engine)
Date: Tue, 03 May 2022 00:06:47 +0000
Message-ID: <124963.c1115482775@nixpkgs.nixlore.dev>
In-Reply-To: <124963@nixpkgs.nixlore.dev>
References: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963#issuecomment-1115482775
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dyaso I think you might need to set the ulimit for nix-daemon itself, for ex. I have this for my machine `systemd.services.nix-daemon.serviceConfig.LimitNOFILE = pkgs.lib.mkForce "40096";` , since is hardcoded by default to 4096
