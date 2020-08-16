From: "orivej-nixos" <orivej-nixos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bschaffl: init at 0.3
Date: Sun, 16 Aug 2020 18:56:52 +0000
Message-ID: <91341.c674563720@nixpkgs.nixlore.dev>
In-Reply-To: <91341@nixpkgs.nixlore.dev>
References: <91341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91341#issuecomment-674563720
X-GitHub-Login: orivej-nixos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do not use `xorg.{}` in buildInputs because it complicates overriding.
