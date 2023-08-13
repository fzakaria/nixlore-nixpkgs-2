From: "hybras" <hybras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: asciidoctor-with-extensions: Remove asciidoctor-rouge gem
Date: Sun, 13 Aug 2023 01:26:46 +0000
Message-ID: <248806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248806
X-GitHub-Login: hybras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/tools/typesetting/asciidoctor-with-extensions/Gemfile

### Describe the bug

The aforementioned ruby library is deprecated. Is functionality has been subsumed into asciidoctor.

### Steps To Reproduce

N/A

### Expected behavior

The dependency on this gem should be removed.

### Additional context

There is no change required from end users. Asciidoctor allows specifying which extensions should be used. Any users of this extension can omit it, and document conversion should be unaffected (included those that depended on this extension). 

### Notify maintainers

@doronbehar 

### Metadata

N/A

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248806
