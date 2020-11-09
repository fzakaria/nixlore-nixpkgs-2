From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: moodle: phpfpm times out
Date: Mon, 09 Nov 2020 07:58:03 +0000
Message-ID: <103187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103187
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
moodle times out when using via httpd

**To Reproduce**
Steps to reproduce the behavior:
1. enable and configure moodle (`services.moodle.enable`)
2. use master from 2020-11-09
3. try to access moodle via http
4. php times out

**Expected behavior**
moodle loads

**Notify maintainers**
@aanderse 

**Metadata**
already switch to older generation

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  - services.moodle
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103187
