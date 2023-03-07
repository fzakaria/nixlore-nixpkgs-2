From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/netdata: bring RFC42 to health configuration
Date: Tue, 07 Mar 2023 21:04:01 +0000
Message-ID: <220047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220047
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Takes the health.d configuration, converts it to attribute sets, and allows changing/augmenting. The result is written to `/etc/netdata/health.d/nixos.conf`, and the stock configuration is ignored.

It also changes the default log configuration to send to syslog, and since it depends on the health.d path, it is probably a mildly breaking change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220047
base-commit: 6a581de7d8bd198627fc954217b9dee20fa9aac5
