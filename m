From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cassandra: fix python reference
Date: Sat, 28 Jan 2023 11:47:26 +0000
Message-ID: <213140.c1407381837@nixpkgs.nixlore.dev>
In-Reply-To: <213140@nixpkgs.nixlore.dev>
References: <213140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213140#issuecomment-1407381837
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it was introduced in #212754. My bad.
I don't think this PR will work. `cqlsh` depends on Python. It won't disturb the build process.
Cassandra 3.0 and 3.11 need Python 2 if recall correctly. Maybe specifying `python` attribute to `python2` in `cassandra_3_0` and `cassandra_3_11` is better.
