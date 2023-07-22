From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord renders a black window on Wayland
Date: Sat, 22 Jul 2023 00:17:58 +0000
Message-ID: <159267.c1646352449@nixpkgs.nixlore.dev>
In-Reply-To: <159267@nixpkgs.nixlore.dev>
References: <159267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159267#issuecomment-1646352449
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does `--use-gl=desktop` do anything at all? It looks like this is supposed to be the default: https://source.chromium.org/chromium/chromium/src/+/main:ui/gl/gl_switches.cc;l=100-101;drc=8bca1335dc7993df8e44307816092f9f9d25d4aa

(Also FWIW, Discord works perfectly fine for me on amdgpu and i915 when started normally (with and without `NIXOS_OZONE_WL=1` set) but `env -u NIXOS_OZONE_WL Discord --use-gl=desktop` is required on the proprietary nvidia drivers.)
