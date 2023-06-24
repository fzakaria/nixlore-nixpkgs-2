From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lemmy
Date: Sat, 24 Jun 2023 19:49:17 +0000
Message-ID: <101777.c1605704677@nixpkgs.nixlore.dev>
In-Reply-To: <101777@nixpkgs.nixlore.dev>
References: <101777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101777#issuecomment-1605704677
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently trying to run the tests and they fail with
```
server # [  163.739484] postgres[1472]: [1472] FATAL:  database "run/postgresql:5432/lemmy" does not exist
server # [  163.767875] lemmy_server[1470]: thread 'main' panicked at 'Error connecting to postgres://lemmy:password@/run/postgresql:5432/lemmy', crates/db_schema/src/utils.rs:161:56
server # [  163.780411] lemmy_server[1470]: note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
server # [  163.874842] systemd[1]: lemmy.service: Main process exited, code=exited, status=101/n/a
server # [  163.885544] systemd[1]: lemmy.service: Failed with result 'exit-code'
```
even on master, is there anything else to do besides `nix-build . -A nixosTests.lemmy`?
