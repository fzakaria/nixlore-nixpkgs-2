From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: disable socket activation by default
Date: Tue, 19 Sep 2023 16:22:50 +0000
Message-ID: <256110.c1726031293@nixpkgs.nixlore.dev>
In-Reply-To: <256110@nixpkgs.nixlore.dev>
References: <256110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256110#issuecomment-1726031293
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option would be `enabled = config.hardware.bluetooth.enable != true; `
Or `mkDefault` it to false in the Bluetooth module
