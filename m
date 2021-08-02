From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rabbitmq-server: 3.8.9 -> 3.9.1
Date: Mon, 02 Aug 2021 16:09:54 +0000
Message-ID: <132416.c891149129@nixpkgs.nixlore.dev>
In-Reply-To: <132416@nixpkgs.nixlore.dev>
References: <132416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132416#issuecomment-891149129
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132416` at b0f33d7c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rabbitmq-server

  6 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '`dirname $0`/rabbitmq-env' doesn't match anything in file '/nix/store/nzdf9jgb0v6j1vnngy48mpdh51bdpiib-rabbitmq-server-3.9.1/sbin/rabbitmq-server'
Near pkgs/servers/amqp/rabbitmq-server/default.nix:65:0:
```
   |
65 |     description = "An implementation of the AMQP messaging protocol";
   | ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

docbook_xml_dtd_45 is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/amqp/rabbitmq-server/default.nix:20:3:
```
   |
20 |   buildInputs =
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

xmlto is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/amqp/rabbitmq-server/default.nix:20:3:
```
   |
20 |   buildInputs =
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

docbook-xsl-nons is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/amqp/rabbitmq-server/default.nix:20:3:
```
   |
20 |   buildInputs =
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

rsync is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/amqp/rabbitmq-server/default.nix:20:3:
```
   |
20 |   buildInputs =
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

zip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/amqp/rabbitmq-server/default.nix:20:3:
```
   |
20 |   buildInputs =
   |   ^
```
--------

Result of `nixpkgs-review pr 132416` at b0f33d7c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rabbitmq-server
