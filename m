From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mailspring started to fail to launch
Date: Sat, 12 Dec 2020 10:47:48 +0000
Message-ID: <106732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106732
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

At some point after a40d653c7b633c09e87160453893ebf02c42729a mailspring got broke, and now it fails to start with:

```
mailspring: ../src/workers/open.cc:28: virtual void OpenWorker::Execute(): Assertion `sqlite3_db_mutex(db->db_handle) == __null' failed.
```

**To Reproduce**

`nix shell nixpkgs#mailspring -c mailspring`.

**Additional context**

I need to learn to bisect the issue

**Notify maintainers**

@toschmidt 

Maintainer information:
```yaml
attribute: mailspring
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106732
