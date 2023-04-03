From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.tensorflow: mark insecure
Date: Mon, 03 Apr 2023 20:43:16 +0000
Message-ID: <224436.r1369775327@nixpkgs.nixlore.dev>
In-Reply-To: <224436@nixpkgs.nixlore.dev>
References: <224436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224436#pullrequestreview-1369775327
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```bash
❯ nix eval github:dotlambda/nixpkgs/tensorflow-insecure#python3Packages.tensorflow-bin.outPath
error: Package ‘python3.10-tensorflow-2.11.0’ in /nix/store/0yapaxkfdvcbk90z962y6jxn8qz9j59s-source/pkgs/development/python-modules/tensorflow/bin.nix:198 is marked as insecure, refusing to evaluate.


       Known issues:
        - CVE-2023-27579
        ...
```

Looks good as far as I'm concerned

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
