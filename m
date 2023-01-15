From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ntfy-sh: Missing data folder
Date: Sun, 15 Jan 2023 15:21:29 +0000
Message-ID: <210933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210933
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the new feature

The ntfy-sh nixos module doesn't include the creation of the auth file which is necessary to create users and restrict access to ntfy topics.
Currently, doing it by hand involves creating a data folder (the folder /var/lib/ntfy-sh is not currently created by the module) and setting the option ``services.ntfy-sh.settings.auth-file = "/var/lib/ntfy-sh/user.db";``.

As in most cases a user is going to want to create users for their instance, the module should handle this use case.

### Notify maintainers
@Tom-Hubrecht

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210933
