From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aspellDicts.en-computers and aspellDicts.en-science source urls no longer exist
Date: Fri, 23 Sep 2022 09:05:03 +0000
Message-ID: <192590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192590
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two aspell dictionaries `en-computers` and `en-science` rely on links that no longer work. For instance, [`en-computers`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/aspell/dictionaries.nix#L906) links to https://mrsatterly.com/computer.dic, which is a 404 when I try to access it. Similarly, [`en-science`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/aspell/dictionaries.nix#L929) links to some generic web-hosting template.

Now, building the packages locally seems to work (with e.g. `nix build --no-substitute --rebuild --option substitute false nixpkgs#aspellDicts.en-computers`), but that must be because the download files are cached somewhere, and I don't know how to get rid of that cache.

###### Notify maintainers

maintainers: @dtzWill (it seems like you last did meaningful updates to these packages)
###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192590
