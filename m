From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: service.uwsgi not creating runDir directory
Date: Sun, 24 Jan 2021 13:08:31 +0000
Message-ID: <110691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110691
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

NixOS service `service.uwsgi` doesn't create the directory `runDir`. This means that the user must manually create that directory and set its ownership and permissions properly, otherwise uwsgi systemd service fails. It'd be nice if those were created automatically because it's not trivial for the user to realize that the failure means that this needs to be done and also it's not trivial how exactly to create the directory (path, ownership, permissions).

**To Reproduce**

If needed, I can add this a bit later when I have more time.

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: service.uwsgi
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110691
