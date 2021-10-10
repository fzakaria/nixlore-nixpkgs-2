From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yarn2nix: fix "rev is not defined"
Date: Sun, 10 Oct 2021 20:02:15 +0000
Message-ID: <141207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141207
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

```
ReferenceError: rev is not defined
    at /nix/store/fg0vcsh2qdiiy54mb4s7i7wylk7j73in-yarn2nix-1.0.0/libexec/yarn2nix/deps/yarn2nix/lib/generateNix.js:92:44
[...]
```


Must have slipped in when incorporating comments on #136922 

###### Things done

Tested that it can build schildichat-desktop with IFD (which previously resulted in the error above)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141207
base-commit: 727fa5a9b152c68c4d04fc9bccfe2918e5f5e734
