From: "iAmMrinal0" <iAmMrinal0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: 404.0.0 -> 405.0.0
Date: Sun, 09 Oct 2022 15:21:31 +0000
Message-ID: <195229.c1272564917@nixpkgs.nixlore.dev>
In-Reply-To: <195229@nixpkgs.nixlore.dev>
References: <195229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195229#issuecomment-1272564917
X-GitHub-Login: iAmMrinal0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pborzenkov spun up a test instance to verify. it seems to work

```
$ results/google-cloud-sdk/bin/gcloud sql connect test-google-cloud-sdk
Allowlisting your IP for incoming connection for 5 minutes...done.
Connecting to database with SQL user [postgres].Password:
psql (12.12 (Ubuntu 12.12-0ubuntu0.20.04.1), server 14.4)
WARNING: psql major version 12, server major version 14.
         Some psql features might not work.
SSL connection (protocol: TLSv1.3, cipher: TLS_AES_256_GCM_SHA384, bits: 256, compression: off)
Type "help" for help.
```
