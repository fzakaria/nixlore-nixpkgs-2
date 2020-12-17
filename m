From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.throw* patterns?
Date: Thu, 17 Dec 2020 03:05:00 +0000
Message-ID: <107079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107079
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just looking for examples of what context people usually provide via `throw` and noticed while searching that there's a lot of overlap/repetition and a few competing variants of some common tropes (for example, throwing on a system/platform/arch mismatch). 

It made me think there might be some consistency/maintenance wins from extracting and standardizing some common throw patterns treewide? 

Sample search: https://github.com/NixOS/nixpkgs/search?q=throw+system+language%3Anix&type=code

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107079
