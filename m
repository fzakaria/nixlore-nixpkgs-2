From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kodi: web interface doesn't work
Date: Mon, 08 Nov 2021 21:25:53 +0000
Message-ID: <145116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145116
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since some time (for sure since the 21.05 release) the web interface that comes with Kodi, called "Chorus 2", doesn't work anymore. Enabling it and connecting to the dedicated port with a browser results in a blank page with a "File not found" at the top.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `services.xserver.desktopManager.kodi.enable = true;`  in configuration.nix or alternatively install the `kodi` package;
2. launch the application and go to the following menu: `⚙ > Services > Control` and enable the web interface;
3. with a browser go to the web interface port, usually http://127.0.0.1:8080 , and verify that the web interface doesn't work

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@aanderse
@cpages
@edwtjo 
@minijackson
@peterhoeg
@sephalon
### Metadata
- system: `"x86_64-linux"`
- host os: `Linux 5.15.0, NixOS, 21.11 (Porcupine)`
- multi-user?: `yes`
- sandbox: `relaxed`
- version: `nix-env (Nix) 2.5pre20211007_844dd90`
- channels(root): `"nixos-21.11pre327669.b67e752c29f"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
- kodi
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145116
