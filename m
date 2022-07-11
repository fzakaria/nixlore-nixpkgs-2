From: "halturin" <halturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenGL not working in Proton
Date: Mon, 11 Jul 2022 11:09:12 +0000
Message-ID: <148483.c1180262054@nixpkgs.nixlore.dev>
In-Reply-To: <148483@nixpkgs.nixlore.dev>
References: <148483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148483#issuecomment-1180262054
X-GitHub-Login: halturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not  sure if its related, but got this error on trying to start Cyberpunk 2077
![image](https://user-images.githubusercontent.com/118860/178251525-5c9cd315-2459-49a5-b393-9e88476fc22d.png)

```
❯❯❯❯ nix-shell -p nix-info --run "nix-info -m"                                 
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.9, NixOS, 22.11 (Raccoon), 22.11pre390544.b39924fc776`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos"`
 - channels(taras): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
```
❯❯❯❯ nix-shell -p glmark2 --run "glmark2"
=======================================================
    glmark2 2021.12
=======================================================
    OpenGL Information
    GL_VENDOR:     AMD
    GL_RENDERER:   AMD Radeon RX 6800 XT (sienna_cichlid, LLVM 13.0.1, DRM 3.46, 5.18.9)
    GL_VERSION:    4.6 (Compatibility Profile) Mesa 22.1.1
=======================================================
[build] use-vbo=false: FPS: 10010 FrameTime: 0.100 ms
```
