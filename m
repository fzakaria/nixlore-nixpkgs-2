From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gwtdragdrop: remove builder.sh
Date: Sun, 21 Nov 2021 11:45:46 +0000
Message-ID: <146754.c974801212@nixpkgs.nixlore.dev>
In-Reply-To: <146754@nixpkgs.nixlore.dev>
References: <146754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146754#issuecomment-974801212
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that the output is the same:

```
# this PR
[nix-shell:~/.cache/nixpkgs-review/pr-146754]$ sha256sum results/gwtdragdrop/share/java/gwt-dnd-2.6.5.jar
dc9dc4c8191293dd4aa78e86b40d314c5a167895ac016eb54a8968a750a6ed1f  results/gwtdragdrop/share/java/gwt-dnd-2.6.5.jar

# master
$ sha256sum ./result/share/java/gwt-dnd-2.6.5.jar
dc9dc4c8191293dd4aa78e86b40d314c5a167895ac016eb54a8968a750a6ed1f  ./result/share/java/gwt-dnd-2.6.5.jar
```

Therea are no other files in the derivation.
