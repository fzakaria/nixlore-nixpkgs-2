From: "xdadrm" <xdadrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Refactor platformio fix ide
Date: Sat, 08 Feb 2025 16:29:43 +0000
Message-ID: <237313.c2645827251@nixpkgs.nixlore.dev>
In-Reply-To: <237313@nixpkgs.nixlore.dev>
References: <237313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237313#issuecomment-2645827251
X-GitHub-Login: xdadrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case someone else wants to run platformio, platformio-ide with  vscodium - I've created a flake that combines  @ppenguin 's PR , @delan 's wiki and notes and a little patching of the platform-ide extension to make it work with vscodium. I use that to compile Tasmota and work on some small esp32 & Arduino projects.

[xdadrm/nixos_use_platformio_patformio-ide_and_vscode](https://github.com/xdadrm/nixos_use_platformio_patformio-ide_and_vscode)

```bash
git clone https://github.com/xdadrm/nixos_use_platformio_patformio-ide_and_vscode.git
cd nixos_use_platformio_patformio-ide_and_vscode
nix develop --build
codium .
```
