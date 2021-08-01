From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] rabbitmq-server: add patches for multiple CVEs
Date: Sun, 01 Aug 2021 18:23:13 +0000
Message-ID: <132313.c890565609@nixpkgs.nixlore.dev>
In-Reply-To: <132313@nixpkgs.nixlore.dev>
References: <132313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132313#issuecomment-890565609
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132313` at 662daf61 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rabbitmq-server

  6 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

rsync is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/amqp/rabbitmq-server/default.nix:39:3:
```
   |
39 |   buildInputs =
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

docbook_xml_dtd_45 is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/amqp/rabbitmq-server/default.nix:39:3:
```
   |
39 |   buildInputs =
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

zip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/amqp/rabbitmq-server/default.nix:39:3:
```
   |
39 |   buildInputs =
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

xmlto is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/amqp/rabbitmq-server/default.nix:39:3:
```
   |
39 |   buildInputs =
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '`dirname $0`/rabbitmq-env' doesn't match anything in file '/nix/store/vfnxrv7ary5kawyw20nq7y0qz66z4xyd-rabbitmq-server-3.8.9/sbin/rabbitmq-server'
Near pkgs/servers/amqp/rabbitmq-server/default.nix:84:0:
```
   |
84 |     description = "An implementation of the AMQP messaging protocol";
   | ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

docbook-xsl-nons is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/amqp/rabbitmq-server/default.nix:39:3:
```
   |
39 |   buildInputs =
   |   ^
```
--------

Result of `nixpkgs-review pr 132313` at 662daf61 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rabbitmq-server
