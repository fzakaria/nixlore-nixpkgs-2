From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot: 3.4.4 -> 3.5
Date: Wed, 17 Aug 2022 14:13:10 +0000
Message-ID: <186692.c1218067525@nixpkgs.nixlore.dev>
In-Reply-To: <186692@nixpkgs.nixlore.dev>
References: <186692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186692#issuecomment-1218067525
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Condition "status < 0" is true. Returned: ERR_CANT_OPEN

Are you using nixos or nix in another system? In non-nixos systems I have faced similar issues with other programs, try building godot with pulseaudio enabled and see if that fixes it.
