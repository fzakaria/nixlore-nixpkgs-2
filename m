From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mautrix python module incorrectly advertises python 3.7 support
Date: Tue, 11 Jan 2022 05:49:14 +0000
Message-ID: <154437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154437
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mautrix` on py3.7 requires `typing_extensions` module ([source](https://github.com/mautrix/python/blob/master/requirements.txt)). `typing_extensions` isn't currently packaged for nix, so `mautrix` won't work on py3.7. It should either be packaged and added as an conditional dependency, or minimal version should be changed to py3.8.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154437
