From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarr: init at 2.3
Date: Sat, 17 Sep 2022 15:39:06 +0000
Message-ID: <191630.r1111447274@nixpkgs.nixlore.dev>
In-Reply-To: <191630@nixpkgs.nixlore.dev>
References: <191630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191630#pullrequestreview-1111447274
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] builds on NixOS unstable
```
$ ./yarr -db ~/tmp/local.db
2022/09/17 16:35:19 main.go:88: using db file /home/phoenix/tmp/local.db
2022/09/17 16:35:19 migration.go:29: db version is 0. migrating to 7
2022/09/17 16:35:19 migration.go:38: [migration:1] starting
2022/09/17 16:35:19 migration.go:54: [migration:1] done
2022/09/17 16:35:19 migration.go:38: [migration:2] starting
2022/09/17 16:35:19 migration.go:54: [migration:2] done
2022/09/17 16:35:19 migration.go:38: [migration:3] starting
2022/09/17 16:35:19 migration.go:54: [migration:3] done
2022/09/17 16:35:19 migration.go:38: [migration:4] starting
2022/09/17 16:35:19 migration.go:54: [migration:4] done
2022/09/17 16:35:19 migration.go:38: [migration:5] starting
2022/09/17 16:35:19 migration.go:54: [migration:5] done
2022/09/17 16:35:19 migration.go:38: [migration:6] starting
2022/09/17 16:35:19 migration.go:54: [migration:6] done
2022/09/17 16:35:19 migration.go:38: [migration:7] starting
2022/09/17 16:35:19 migration.go:54: [migration:7] done
2022/09/17 16:35:19 main.go:135: starting server at http://127.0.0.1:7070
```
- [x] binary works with provided test steps.
- [x] license correct

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
