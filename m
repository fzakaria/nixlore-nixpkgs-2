From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: detects parallels virtualization
Date: Thu, 30 Jun 2022 02:29:06 +0000
Message-ID: <179487.c1170680180@nixpkgs.nixlore.dev>
In-Reply-To: <179487@nixpkgs.nixlore.dev>
References: <179487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179487#issuecomment-1170680180
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@catap setting `systemd.package` to a custom systemd package with the patch, but not overriding `pkgs.systemd` shouldn't cause a mass rebuild.
