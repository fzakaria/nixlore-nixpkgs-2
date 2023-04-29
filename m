From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawio: build from source
Date: Sat, 29 Apr 2023 17:30:48 +0000
Message-ID: <228907.rc1181106216@nixpkgs.nixlore.dev>
In-Reply-To: <228907.patch.8f1451462e15@nixpkgs.nixlore.dev>
References: <228907@nixpkgs.nixlore.dev> <228907.patch.8f1451462e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228907#discussion_r1181106216
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawio/default.nix b/pkgs/applications/graphics/drawio/default.nix

Thanks a lot for the PR, I was planning to port it during the summer, but your help is welcome :hugs:

Apps run and works as expected. The GUI is working fine too, even though I got a weird error message that I didn't have with the current package
```bash
did not find extension DRI_Mesa version 1
failed to bind extensions
MESA-LOADER: failed to open zink: /run/opengl-driver/lib/dri/zink_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri, suffix _dri)
```
Result of `nixpkgs-review pr 228907` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built:

- drawio
- drawio-headless
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- python310Packages.mkdocs-drawio-exporter
- python310Packages.mkdocs-drawio-exporter.dist
- python311Packages.mkdocs-drawio-exporter
- python311Packages.mkdocs-drawio-exporter.dist
