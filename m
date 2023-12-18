From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/monado: init
Date: Mon, 18 Dec 2023 20:40:58 +0000
Message-ID: <245005.c1861586562@nixpkgs.nixlore.dev>
In-Reply-To: <245005@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005#issuecomment-1861586562
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slightly OT but have you managed to get any OpenVR games running using opencomposite?   
Whenever I start BeatSaber with `PRESSURE_VESSEL_FILESYSTEMS_RW=$XDG_RUNTIME_DIR/monado_comp_ipc WINEDLLOVERRIDES="winhttp=native,builtin" XR_RUNTIME_JSON=/run/current-system/sw/share/openxr/1/openxr_monado.json VR_OVERRIDE="/nix/store/28xa4538qymwjm7qkf0g0s4p2s9cd0vy-opencomposite-unstable-2023-09-11/lib/opencomposite" %command% --verbose` `C:\windows\system32\steam.exe` tries to deref `0x0000000000000000` and the game doesn't launch.
