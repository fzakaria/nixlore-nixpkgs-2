From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] NixOS manual: fix ACME certificates in Nginx configuration sample
Date: Sat, 02 Apr 2022 16:20:46 +0000
Message-ID: <166942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166942
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current NixOS configuration sample literally contained a `security.` option inside `nginx.` making this to be an invalid part of NixOS configuration. I added comment sign `#` in the beginning of this line to make this clearer for newcomers who may copy the whole configuration sample and wonder why doesn't this work.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/166942
base-commit: a0a77f1c738384eb82560b9d359e27afb35c4dfc
