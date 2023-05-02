From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river: copy wayland-session from contrib
Date: Tue, 02 May 2023 12:20:09 +0000
Message-ID: <163391.c1531379836@nixpkgs.nixlore.dev>
In-Reply-To: <163391@nixpkgs.nixlore.dev>
References: <163391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163391#issuecomment-1531379836
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me with ReGreet, just need to set `services.xserver.displayManager.sessionPackages = [ pkgs.river ]`.
