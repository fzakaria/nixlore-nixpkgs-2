From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: redshift: 'vidmode' option disappeared
Date: Wed, 19 May 2021 14:20:53 +0000
Message-ID: <123687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123687
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Since gtk2 switched from mesa to libGL in  cd65dfa14cd2b0e665dd37595ded55b23f1e52cd, `redshift -m list` no longer lists `vidmode` as an option.

I guess we don't use it anymore? I used it to be able to (manually) adjust the brightness of my display independently of redshift (autmatically) adjusting the color balance.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123687
