From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.401.1 -> 2.401.2
Date: Fri, 14 Jul 2023 20:59:46 +0000
Message-ID: <229865.c1636437657@nixpkgs.nixlore.dev>
In-Reply-To: <229865@nixpkgs.nixlore.dev>
References: <229865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229865#issuecomment-1636437657
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests succeeded:

```
$ nix-build -A jenkins.tests
trace: warning: Module argument `nodes.master.config` is deprecated. Use `nodes.master` instead.
/nix/store/52j3h43sjg9scwhpwxjg366k94fvpmsm-vm-test-run-jenkins
/nix/store/pl2f4b515gx4nbpkq9gdv0gnkwqbwlsf-vm-test-run-jenkins-cli
```
