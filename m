From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: get system type from pkgs instance
Date: Sat, 06 Aug 2022 02:07:05 +0000
Message-ID: <182983.c1207126065@nixpkgs.nixlore.dev>
In-Reply-To: <182983@nixpkgs.nixlore.dev>
References: <182983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182983#issuecomment-1207126065
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I totally missed the `system = null` change on the `nixosConfigurations` flake function!

Just bumped nixpkgs today and realised this totally solves what this PR was created for. Closing this.

Thanks again! The new system options seem a lot better for cross compiling entire nixos configurations.
