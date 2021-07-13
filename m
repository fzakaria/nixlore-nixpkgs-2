From: "wildthyme" <wildthyme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gollum does not include dependencies for non-default renderers (org-mode etc.)
Date: Tue, 13 Jul 2021 20:59:09 +0000
Message-ID: <130131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130131
X-GitHub-Login: wildthyme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Gollum [supports a variety of markup languages](https://github.com/gollum/gollum#markups), but the package doesn’t include the relevant gems (notably `org-ruby`).

**To Reproduce**
Steps to reproduce the behavior:
1. `services.gollum.enable = true;`
2. Make a new page with format set to org-mode
3. `Failed to render page: cannot load such file -- org-ruby`

**Expected behavior**
Ought to render the org markup

**Notify maintainers**
@erictapen 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.43, NixOS, 21.11.20210616.0747387 (Porcupine)`
 - multi-user?: `yes`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130131
