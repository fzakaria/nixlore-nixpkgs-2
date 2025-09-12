From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.med-module: reactive examples
Date: Fri, 12 Sep 2025 13:26:52 +0000
Message-ID: <236047.c3285303190@nixpkgs.nixlore.dev>
In-Reply-To: <236047@nixpkgs.nixlore.dev>
References: <236047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236047#issuecomment-3285303190
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the latest hackage bump, the package now builds:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 236047`
Commit: `3435e2b84f0958fa664d0b6dcad38e79fcdcb347`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- haskellPackages.med-module
- haskellPackages.med-module.doc

---

Once `enableSeparateBinOutput` is added, we can merge this.
