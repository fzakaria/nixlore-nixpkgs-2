From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tuxedo-rs: init at 0.2.2
Date: Wed, 24 May 2023 07:51:42 +0000
Message-ID: <231384.rc1203631444@nixpkgs.nixlore.dev>
In-Reply-To: <231384.patch.01cc0a605a03@nixpkgs.nixlore.dev>
References: <231384@nixpkgs.nixlore.dev> <231384.patch.01cc0a605a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231384#discussion_r1203631444
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/tuxedo-rs.nix b/nixos/modules/services/hardware/tuxedo-rs.nix

`systemd.services.<name>.description`  should be of type string.
Please change it to `description = "Tuxedo Tailor hardware control service";`
