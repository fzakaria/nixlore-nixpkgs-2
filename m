From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using ZFS on desktop with stock kernel is bad experience
Date: Sun, 21 Jan 2024 11:48:29 +0000
Message-ID: <169457.c1902603887@nixpkgs.nixlore.dev>
In-Reply-To: <169457@nixpkgs.nixlore.dev>
References: <169457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169457#issuecomment-1902603887
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * the `udev` modifications mentioned by Shawn8901

fyi in case someone else comes around the udev changes, they are applied by default since https://github.com/NixOS/nixpkgs/pull/250308 (https://github.com/NixOS/nixpkgs/issues/169457#issuecomment-1705486693) that should be in nixos stable since 23.11. So for that part there should not be the need to do any manual changes.
