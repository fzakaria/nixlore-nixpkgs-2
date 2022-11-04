From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mutt: add options to disable support for pop3 and smtp
Date: Fri, 04 Nov 2022 03:36:45 +0000
Message-ID: <199457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199457
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default configuration is unaffected -- both are enabled, but new options make
it easier to recompile mutt without redundant pop3/smtp support for setups
where something else provides MTA functionality.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/199457
base-commit: c89b82b451d88e1aa2b5e018dd3cc7d02b6b3224
