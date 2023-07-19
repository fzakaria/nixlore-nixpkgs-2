From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Engelsystem default values cannot be overridden
Date: Wed, 19 Jul 2023 14:49:14 +0000
Message-ID: <244360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244360
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The engelsystem package comes with default config settings, that cannot be overridden.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up engelsystem
2. Configure `tshirt_sizes` configuration
3. Notice how your configured `tshirt_sizes` are mixed with those from `config.default.php`

### Expected behavior
The user specified config should be authoritative.

We should probably remove the default config and migrate important defaults into a freeform type config option, so they become overridable.

### Additional context
The same applies to e.g. `password_algorithm`, where I would like to set `PASSWORD_ARGON2ID`, but nothing happens and it instead uses some blowfish variant.

### Notify maintainers
@Kloenk

### Metadata
Engelsystem 3.3.0
NixOS 23.05/Unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244360
