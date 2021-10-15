From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Multiple perl packages
Date: Fri, 15 Oct 2021 13:15:04 +0000
Message-ID: <133753.c944289320@nixpkgs.nixlore.dev>
In-Reply-To: <133753@nixpkgs.nixlore.dev>
References: <133753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133753#issuecomment-944289320
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MongoDB tests take quite a bit of time due to several timeouts, but let's patch this in a separate PR.

```
t/connection.t ............................. skipped: no mongod on localhost:27017 and $ENV{MONGOD} not set
```

https://metacpan.org/release/MONGODB/MongoDB-v2.2.2/source/t/lib/MongoDBTest.pm#L134
