From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_miniflux:_2.0.34_=E2=86=92_2.0.35?=
Date: Sat, 22 Jan 2022 22:09:02 +0000
Message-ID: <156144.r860245696@nixpkgs.nixlore.dev>
In-Reply-To: <156144@nixpkgs.nixlore.dev>
References: <156144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156144#pullrequestreview-860245696
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Builds and runs successfully on `x86_64-darwin`.

```
$ /nix/store/p4kw14b2d8nrnd7hhj4vnr1sw8d1j8w1-miniflux-2.0.35/bin/miniflux --help
Usage of /nix/store/p4kw14b2d8nrnd7hhj4vnr1sw8d1j8w1-miniflux-2.0.35/bin/miniflux:
  -c string
    	Load configuration file
  -config-dump
    	Print parsed configuration values
  -config-file string
    	Load configuration file
  -create-admin
    	Create admin user
  -debug
    	Show debug logs
  -flush-sessions
    	Flush all sessions (disconnect users)
  -healthcheck string
    	Perform a health check on the given endpoint (the value "auto" try to guess the health check endpoint).
  -i	Show application information
  -info
    	Show application information
  -migrate
    	Run SQL migrations
  -reset-feed-errors
    	Clear all feed errors for all users
  -reset-password
    	Reset user password
  -v	Show application version
  -version
    	Show application version
```

Reviewed-by: ghost <ghost@users.noreply.github.com>
