From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sqlite-utils: depend on sqlite-fts4
Date: Sun, 13 Dec 2020 18:48:55 +0000
Message-ID: <104253.c744051132@nixpkgs.nixlore.dev>
In-Reply-To: <104253@nixpkgs.nixlore.dev>
References: <104253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104253#issuecomment-744051132
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks to be a small flakey difference. I'm okay with just disabling the tests
```
builder for '/nix/store/x10pnlagpnchjc73wqp38isjq1045pzz-python3.7-sqlite-utils-3.0.drv' failed with exit code 1; last 10 log lines:
          assert 0 == result.exit_code
          size_after_optimize = os.stat(db_path).st_size
  >       assert size_after_optimize < size_before_optimize
  E       assert 1667072 < 1662976
```
