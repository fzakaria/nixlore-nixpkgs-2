From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: readelf: Error: /lib64/libtbb.so: Failed to read file header
Date: Fri, 03 Feb 2023 00:38:35 +0000
Message-ID: <214287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214287
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Seems like the file `/lib64/libtbb.so` in steam-run is not valid:
```
$ steam-run bash
$ readelf -d /lib64/libtbb.so
readelf: Error: /lib64/libtbb.so: Failed to read file header
```
This library is needed to run some softwares like upbge.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install steam-run and run the above commands

### Notify maintainers

@thoughtpolice @dizfer @jagajaga @jonringer 

### Metadata

Runnig 2caf4ef5005ecc68141ecb4aac271079f7371c44

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214287
