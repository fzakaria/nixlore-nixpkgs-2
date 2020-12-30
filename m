From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tensorflow1: disable sysctl.h in hwloc
Date: Wed, 30 Dec 2020 06:25:28 +0000
Message-ID: <107944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107944
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to override tensorflow's hwloc configuration, since it forces
sysctl.h usage which is removed since glibc 2.31. This does not appear
to effect tensorflow2.

See also https://github.com/tensorflow/tensorflow/issues/45861

Fixes #104801

###### Things done

- Built on platform(s)
   - [x] NixOS

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107944
base-commit: 5dbf5f90d97c0af9efd36ecfdb8648e74ce39532
