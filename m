From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build more Vulkan drivers on aarch64-linux
Date: Sat, 31 Dec 2022 21:25:40 +0000
Message-ID: <200356.c1368282110@nixpkgs.nixlore.dev>
In-Reply-To: <200356@nixpkgs.nixlore.dev>
References: <200356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200356#issuecomment-1368282110
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 @zhaofengli @primeos do you guys think it's feasible to have an `extraDrivers` output that we manually add to `hardware.opengl.extraPackages = [ pkgs.mesa.extraDrivers ]` to provide `zink`, `d3d12` and `asahi` for people with WSL and M1s and other weird platforms?

(I would guess it is, but it's better to ask if you guys see any blockers ahead to avoid unnecessary attempts)

(this output would have all of them, not just the ones from "auto")
