From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] istioctl: enable tests
Date: Tue, 05 Apr 2022 21:25:47 +0000
Message-ID: <167422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167422
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

istioctl: enable tests

```
running tests
=== RUN   TestIstioctlMain
1.13.2
--- PASS: TestIstioctlMain (0.00s)
PASS
ok      istio.io/istio/istioctl/cmd/istioctl    0.035s
```

There is a single test for version, but new tests might be added later on upstream. So it is better to keep tests here enabled.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/167422
base-commit: f013f66c14bf36f12cd4eda428185e4b656fc37b
