From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vivaldi-ffmpeg-codecs broken in newest version
Date: Sat, 15 Jul 2023 09:30:27 +0000
Message-ID: <243618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243618
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Proprietary HTML5 videos break the whole site

Workaround is to disable `proprietaryCodecs`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Override Vivaldi package with `proprietaryCodecs = true`
2. Use the package in your Configuration (home-manager)
3. Open YouTube

### Expected behavior
YouTube should display and the video should play.
### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/86004375/34c3b0c7-03fa-42e6-be44-38a28ba65001)

### Notify maintainers

@otwieracz @badmutex @betaboon @cawilliamson @lluchs 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.1-xanmod1, NixOS, 23.11 (Tapir), 23.11.20230713.e74e684`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/3z2ddp392iwz4dm4f040p55gylzcxyfg-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243618
