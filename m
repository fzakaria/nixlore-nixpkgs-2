From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] auto-cpufreq: actually run as deamon
Date: Fri, 28 Apr 2023 11:38:20 +0000
Message-ID: <228721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228721
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream service definition uses the (undocumented) --daemon option, which causes the process to stay running and not exit immediately.  So we need to mimic that, as otherwise the service is useless.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/228721
base-commit: 3b2220d44874e8802e4228ab25c74e20d9441072
