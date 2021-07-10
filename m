From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetty: 9.4.41.v20210516 -> 9.4.43.v20210629
Date: Sat, 10 Jul 2021 03:55:58 +0000
Message-ID: <129811.r703468370@nixpkgs.nixlore.dev>
In-Reply-To: <129811@nixpkgs.nixlore.dev>
References: <129811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129811#pullrequestreview-703468370
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Confirmed that jetty works:

```
nix-build -A jetty https://github.com/r-ryantm/nixpkgs/archive/9ee9cd1e370f4de3293b417acdfe756e723c6ec9.tar.gz
nix run nixpkgs.openjdk -c java -jar ./result/start.jar
ERROR : Nothing to start, exiting ...

Usage: java -jar $JETTY_HOME/start.jar [options] [properties] [configs]
       java -jar $JETTY_HOME/start.jar --help  # for more information
```

Reviewed-by: emmanuelrosa <emmanuelrosa@users.noreply.github.com>
