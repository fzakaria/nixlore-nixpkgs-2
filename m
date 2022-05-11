From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /run/opengl-driver is sometimes missing
Date: Wed, 11 May 2022 15:37:52 +0000
Message-ID: <172579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172579
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Sometimes, `/run/opengl-driver` does not exist after boot. It is created after re-running the system activation script.

When the file is missing, it causes my Wayland compositor to fail to start as it cannot load the drivers. This has affected both Sway and Wayfire.

### Steps To Reproduce
I'm not sure how to reproduce this issue because it doesn't occur every time the machine is booted.

### Expected behavior
`/run/opengl-driver` should always exist, or be created.

### Additional context
This has happened with both Nvidia and Intel graphics, on different machines.

OpenGL is enabled using `hardware.opengl.enable = true`.

### Notify maintainers
Pinging some people who have edited the OpenGL module in the last few years.
@ambrop72 @jameysharp @joachifm @abbradar @delroth @jonringer

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.5, NixOS, 22.05 (Quokka), 22.05.20220505.c777cdf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172579
