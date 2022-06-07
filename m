From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: how to start the gitlab-runner with debug logging ?
Date: Tue, 07 Jun 2022 12:18:59 +0000
Message-ID: <176700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176700
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I would like to enable the "debug" setting of the gitlab-runner but I couldn't find an easy way out with the module options. It might be doable by overriding the systemd config . I solved it locally by adding             `".log_level = ${toJSON "debug"}"` line 102.
Not sure what's best here.

## Technical details

current master

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176700
