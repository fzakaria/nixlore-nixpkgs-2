From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] write_stylus: update website and download url
Date: Fri, 14 Oct 2022 11:59:49 +0000
Message-ID: <195963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195963
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem: www.styluslabs.com does not resolve so the package can not be downloaded:
```
> curl www.styluslabs.com
curl: (6) Could not resolve host: www.styluslabs.com
```
Solution: use styluslabs.com:
```
> curl styluslabs.com
<!DOCTYPE html>
...
```
---

BTW thanks for making this package originally :smiley:

---
GitHub: https://github.com/NixOS/nixpkgs/pull/195963
base-commit: 5e66f427c661955f08d55f654e82bab1b1a7abc1
