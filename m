From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jekyll sitemap plugin generates lastmod = EPOCH for all files
Date: Wed, 25 Aug 2021 15:37:08 +0000
Message-ID: <135682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135682
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrapped jekyll setup into nix and added [sitemap](https://github.com/jekyll/jekyll-sitemap) plugin.

Behavior is very logic for both nix and sitemap generator,  nix makes timestamps for all files equal to EPOCH, and sitemap generator looks at these timestamps to understand what was changed!

Final output is totally unusable.

I don't know a good solution. 

On jekyll side I will try to enforce lastmod with some option post processing regex ;).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135682
