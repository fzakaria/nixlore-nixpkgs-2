From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenRGB systemd service conflicts with user-level configurations
Date: Wed, 06 Mar 2024 18:56:23 +0000
Message-ID: <251220.c1981573188@nixpkgs.nixlore.dev>
In-Reply-To: <251220@nixpkgs.nixlore.dev>
References: <251220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251220#issuecomment-1981573188
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor Hey I did actually get it figured out a bit ago! My [desktop's config](https://github.com/NovaViper/NixConfig/blob/main/hosts/ryzennova/default.nix) includes an activation script that appends the extra settings into the OpenRGB.json under the system folder.
