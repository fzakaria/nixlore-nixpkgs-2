From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python310Packages.tensorflow-datasets: mark broken
Date: Tue, 04 Oct 2022 15:58:25 +0000
Message-ID: <194438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194438
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python310Packages.tensorflow-datasets: mark broken

  > ERROR: No matching distribution found for protobuf<4,>=3.12.2

  logs: https://termbin.com/6156h
  Arch: `linux-x86_64`.

* Goal is to avoid **false positive** in upstream builds.
  - Please, feel free to propose a fix in a **new** PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/194438
base-commit: 2380304ae4975ef0d6ba13b64f990e94e8c5fdbb
