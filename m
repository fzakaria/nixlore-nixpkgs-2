From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: File-roller extracts an empty file from apk
Date: Mon, 07 Nov 2022 08:35:00 +0000
Message-ID: <199992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199992
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Test file.
[EarthViewForMuzei-2.1.zip](https://github.com/NixOS/nixpkgs/files/9949492/EarthViewForMuzei-2.1.zip)
When open and extract it with file-roller, an empty file with the same name will be extracted, i.e. `EarthViewForMuzei-2.1`. This file does not exist in the apk and I can't see that with unzip and bsdtar.

### Notify maintainers

@jtojnar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199992
