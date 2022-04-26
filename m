From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: godot-export-templates: Linux exports are huge
Date: Tue, 26 Apr 2022 19:37:04 +0000
Message-ID: <170470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170470
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The nixpkgs Godot export template for Linux is huge (about 500MB) and causes
all game exports to be at least as heavy.

### Expected behavior

The export template and exported games should have the reasonable base size
below 50MB, like when generated with the pre-compiled binary templates
downloaded directly from the Godot website.

### Additional context

Stripping the export templates may help, as suggested in the upstream
documentation:
https://docs.godotengine.org/en/stable/development/compiling/optimizing_for_size.html

Not sure of why it's not done automatically.

### Notify maintainers

CC: @Twey @jojosch

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170470
