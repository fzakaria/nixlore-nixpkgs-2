From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.mergeImages has a confusing name
Date: Fri, 10 Sep 2021 17:07:12 +0000
Message-ID: <137301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137301
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
One may think that `mergeImages` can combine two docker images into one, which makes some sense since store paths don't conflict. But it doesn't do that and rather creates an archive of several images bundled together that can all be loaded with single `docker load` command.

Maybe a name like `packageMultipleImages` or `bundleMultipleImages` would make the purpose more clear.

### Notify maintainers
@roberth

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137301
