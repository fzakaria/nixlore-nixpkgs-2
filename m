From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: enable tests
Date: Sat, 30 Apr 2022 23:45:45 +0000
Message-ID: <170828.c1114073336@nixpkgs.nixlore.dev>
In-Reply-To: <170828@nixpkgs.nixlore.dev>
References: <170828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170828#issuecomment-1114073336
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the following output for the failing test:

```
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1450
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1450
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1450
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1450
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1450
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1450
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1450
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1450
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1450
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1450
RUN: failed to start the DICT server
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1451
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1451
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1451
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1451
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1451
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1451
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1451
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1451
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1451
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1451
RUN: failed to start the SMB server
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1452
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1452
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1452
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1452
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1452
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1452
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1452
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1452
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1452
env: python3: No such file or directory
== Contents of files in the log/ dir after test 1452
RUN: failed to start the TELNET server
test 1453... exit FAILED
```

It's complaining about a few things I could try to fix such as a missing `python3` command and being unable to start the `TELNET server`.
