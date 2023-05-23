From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tuxedo-rs: init at 0.2.2
Date: Tue, 23 May 2023 23:26:56 +0000
Message-ID: <231384.rc1203147955@nixpkgs.nixlore.dev>
In-Reply-To: <231384.r1440705816@nixpkgs.nixlore.dev>
References: <231384@nixpkgs.nixlore.dev> <231384.r1440705816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231384#discussion_r1203147955
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tailor_gui/default.nix b/pkgs/os-specific/linux/tailor_gui/default.nix

Please change `description = lib.literalMD "Rust GUI for interacting with hardware from TUXEDO Computers";` to `description = "Rust GUI for interacting with hardware from TUXEDO Computers";` and `longDescription = lib.mdDoc ''
      An alternative to the [TUXEDO Control Center](https://www.tuxedocomputers.com/en/TUXEDO-Control-Center.tuxedo),
      written in Rust.
    '';` to `longDescription =  ''An alternative to the TUXEDO Control Center  (https://www.tuxedocomputers.com/en/TUXEDO-Control-Center.tuxedo), written in Rust. '';`. In both cases, a string is expected here.
