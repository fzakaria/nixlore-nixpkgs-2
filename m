From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maven: specify mainProgram
Date: Tue, 06 Jun 2023 18:08:16 +0000
Message-ID: <236320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236320
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Before:

```
$ nix run nixpkgs#maven
error: unable to execute '/nix/store/6z9ag3ihc8mq2hzsw48lhbznvzny65nz-apache-maven-3.8.6/bin/apache-maven': No such file or directory
```

After this change, we can `nix run` maven as expected.

###### Things done

This is a trivial, no-build change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/236320
base-commit: 9328447b76c8499916a2c24f036683d6327b9693
