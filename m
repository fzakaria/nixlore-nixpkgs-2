From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.openswoole: init at 4.11.1
Date: Tue, 12 Apr 2022 11:06:58 +0000
Message-ID: <168149.c1096581226@nixpkgs.nixlore.dev>
In-Reply-To: <168149@nixpkgs.nixlore.dev>
References: <168149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168149#issuecomment-1096581226
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the tests assumes you have a MySQL and Redis instance running: https://github.com/openswoole/swoole-src/blob/master/tests/README.md. In the log it looks like all tests are skipped except one which fails instead. You need to either provide an environment where the tests can run, i.e. launch MySQL and Redis in the test phase, or just disable the tests, since they're useless otherwise.
