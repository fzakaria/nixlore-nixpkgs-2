From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/minio: fix startup issue
Date: Thu, 18 Aug 2022 15:02:27 +0000
Message-ID: <187299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187299
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes this problem with minio service on boot:

> {"level":"FATAL","errKind":"","time":"2022-08-18T14:59:08.027689427Z","message":"host in server address should be this server","error":{"message":"host in server address should be this server","source":["cmd/server-main.go:439:cmd.serverMain()"]}}

---
GitHub: https://github.com/NixOS/nixpkgs/pull/187299
base-commit: 14157eb4ba0fdc13f12068e57d88ed4fb239636e
