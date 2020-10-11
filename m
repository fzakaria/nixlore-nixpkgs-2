From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redis: listen on localhost by default
Date: Sun, 11 Oct 2020 01:12:50 +0000
Message-ID: <100192.c706633913@nixpkgs.nixlore.dev>
In-Reply-To: <100192@nixpkgs.nixlore.dev>
References: <100192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100192#issuecomment-706633913
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evindence that pretty much all other DB servers listen to `127.0.0.1` by default in NixOS:

## memcached

https://github.com/NixOS/nixpkgs/blob/7badbf18c45b7490d893452beb8950d966327831/nixos/modules/services/databases/memcached.nix#L28-L31

## postgresql

https://github.com/NixOS/nixpkgs/blob/7badbf18c45b7490d893452beb8950d966327831/nixos/modules/services/databases/postgresql.nix#L184-L192

## neo4j

https://github.com/NixOS/nixpkgs/blob/7badbf18c45b7490d893452beb8950d966327831/nixos/modules/services/databases/neo4j.nix#L154-L156

## couchdb

https://github.com/NixOS/nixpkgs/blob/7badbf18c45b7490d893452beb8950d966327831/nixos/modules/services/databases/couchdb.nix#L108-L110

## mongodb

https://github.com/NixOS/nixpkgs/blob/7badbf18c45b7490d893452beb8950d966327831/nixos/modules/services/databases/mongodb.nix#L48-L51

## influxdb

https://github.com/NixOS/nixpkgs/blob/7badbf18c45b7490d893452beb8950d966327831/nixos/modules/services/databases/influxdb.nix#L10

https://github.com/NixOS/nixpkgs/blob/7badbf18c45b7490d893452beb8950d966327831/nixos/modules/services/databases/influxdb.nix#L176

## cassandra

https://github.com/NixOS/nixpkgs/blob/7badbf18c45b7490d893452beb8950d966327831/nixos/modules/services/databases/influxdb.nix#L176

## cockroachdb

https://github.com/NixOS/nixpkgs/blob/7badbf18c45b7490d893452beb8950d966327831/nixos/modules/services/databases/cockroachdb.nix#L36-L41
