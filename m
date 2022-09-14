From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mupdf is built without clipboard or unicode input support
Date: Wed, 14 Sep 2022 08:47:31 +0000
Message-ID: <191164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191164
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`mupdf` is built without clipboard or unicode input support. It prints the following warnings to the console

```
warning: This version of MuPDF has been built WITHOUT clipboard or unicode input support!
warning: Please file a complaint with your friendly local distribution manager.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `mupdf anything.pdf` and observe the CLI output.

### Expected behavior
`mupdf` does not output any warnings and supports clipboard

### Notify maintainers
@vrthra @fpletz 

### Metadata

Used mupdf from its last nixpkgs change 48728f5ca4b90407bc83fd02ab5ca7f6ed9d9d93

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191164
