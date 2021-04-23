From: "rahul-thakoor" <rahul-thakoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grafana fails to compile for armv7l-unknown-linux-gnueabihf
Date: Fri, 23 Apr 2021 14:19:04 +0000
Message-ID: <120345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120345
X-GitHub-Login: rahul-thakoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am unable to cross compile grafana for armv7l 

**To Reproduce**
Steps to reproduce the behavior:
1.Using docker, and `nixos/nix` as base image
2. run `nix build -f channel:nixos-unstable pkgsCross.armv7l-hf-multiplatform.grafana`

**Expected behavior**
Grafana package is built for target `armv7l-unknown-linux-gnueabihf`.

**Screenshots**
```
builder for '/nix/store/1fc7w5ww2g3zbh5hwvdxxcqdca7660w1-grafana-7.5.2-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 1; last 10 log lines:
github.com/aws/aws-sdk-go/service/resourcegroupstaggingapi/resourcegroupstaggingapiiface
github.com/aws/aws-sdk-go/service/servicequotas
github.com/aws/aws-sdk-go/service/servicequotas/servicequotasiface
github.com/grafana/grafana/pkg/util/retryer
github.com/grafana/grafana/pkg/services/provisioning/utils
github.com/grafana/grafana/pkg/services/provisioning/values
gopkg.in/yaml.v2
github.com/grafana/grafana/pkg/services/provisioning/datasources
github.com/grafana/grafana/pkg/services/teamguardian
github.com/ua-parser/uap-go/uaparser
error: build of '/nix/store/1fc7w5ww2g3zbh5hwvdxxcqdca7660w1-grafana-7.5.2-armv7l-unknown-linux-gnueabihf.drv' failed
```

**Additional context**
Very beginner nixpkgs user

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120345
