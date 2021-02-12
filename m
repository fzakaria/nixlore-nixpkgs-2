From: "toraritte" <toraritte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [NixOS manual] `use-binary-caches` -> `substitute`
Date: Fri, 12 Feb 2021 14:43:02 +0000
Message-ID: <112907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112907
X-GitHub-Login: toraritte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the NixOS manual under [48.5. Network Problems](https://nixos.org/manual/nixos/stable/#sec-nix-network-issues), it says that one "_can disable the use of the binary cache by adding `--option use-binary-caches false`_" but there is no `use-binary-caches` option; I believe it was renamed to [`substitute`](https://nixos.org/manual/nix/stable/#conf-substitute).

```text
$nix-shell --option use-binary-caches false -p hello
warning: unknown setting 'use-binary-caches'

$ nix-shell --option substitute false -p hello
# works
```

---

Couldn't find this one reported yet. Would love to create a PR but have to figure out how (and find the time to do it).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112907
