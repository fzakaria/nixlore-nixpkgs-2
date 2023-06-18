From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nc4nix` was not supposed to be used and packaged
Date: Sun, 18 Jun 2023 12:05:52 +0000
Message-ID: <238405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238405
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After discussing with @ajs124 in the news issue, which lead to #238402.

We learned that `nc4nix` had no license information when it was introduced in https://github.com/NixOS/nixpkgs/pull/197373 and was rehosted on your Git @onny in violation of their copyright.

Furthermore, the author has no plan to support `nc4nix` in nixpkgs, therefore, it has become a liability more than anything else at this point.

@onny please remove `nc4nix` from nixpkgs and let's start looking for another solution for auto-updates, one which can also be compatible with the licensing information problem.

cc @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238405
