From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.confluent-kafka: 1.6.0 -> 1.6.1
Date: Sat, 27 Mar 2021 02:43:32 +0000
Message-ID: <117747.c808629786@nixpkgs.nixlore.dev>
In-Reply-To: <117747@nixpkgs.nixlore.dev>
References: <117747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117747#issuecomment-808629786
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117747` at f6857627 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.streamz
- python39Packages.streamz

  2 packages built successfully:

- python38Packages.confluent-kafka
- python39Packages.confluent-kafka

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/confluent-kafka/default.nix:18:0:
```
   |
18 |     description = "Confluent's Apache Kafka client for Python";
   | ^
```
--------

Result of `nixpkgs-review pr 117747` at f6857627 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- python38Packages.streamz
- python39Packages.streamz

  2 packages built successfully:

- python38Packages.confluent-kafka
- python39Packages.confluent-kafka

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/confluent-kafka/default.nix:18:0:
```
   |
18 |     description = "Confluent's Apache Kafka client for Python";
   | ^
```
