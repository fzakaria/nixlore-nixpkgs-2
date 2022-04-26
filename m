From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: godot-export-templates: missing templates for targets other than Linux
Date: Tue, 26 Apr 2022 19:36:48 +0000
Message-ID: <170469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170469
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the issue

`pkgs.godot-export-templates` only has contains a template for Linux/X11
x86_64, whereas the pre-built binary archive on the official website has
templates for:

- Android
- iPhone
- Linux/X11 (i386, x86_64)
- OS X
- WebAssembly
- Windows UWP (ARM, x86, x64)
- Windows (32, 64bits)

### Expected behavior

We should have those export templates as well?

### Additional context

Some of the missing templates (WebAssembly) can probably be cross-built with
little modifications. Other platforms might be more tricky.

### Notify maintainers

CC: @Twey @jojosch

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170469
