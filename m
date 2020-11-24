From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: asciidoctor missing tilt
Date: Tue, 24 Nov 2020 22:39:26 +0000
Message-ID: <104815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104815
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Cannot use custom templates due to missing dependency.

**To Reproduce**
Steps to reproduce the behavior:

```
> asciidoctor -T test test.adoc
asciidoctor: FAILED: 'tilt' could not be loaded
  You must have the tilt gem installed (gem install tilt) to use custom backend templates
```

**Notify maintainers**

@gpyh @nicknovitski

**Metadata**

 - host os: `Linux 5.4.75, NixOS, 20.09.1693.d12178b1c4a (Nightingale)`
 - version: `nix-env (Nix) 2.3.7`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104815
