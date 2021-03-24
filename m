From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.json-schema-for-humans: 0.27.1 -> 0.31.0
Date: Wed, 24 Mar 2021 17:41:44 +0000
Message-ID: <115114.c806028157@nixpkgs.nixlore.dev>
In-Reply-To: <115114@nixpkgs.nixlore.dev>
References: <115114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115114#issuecomment-806028157
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like that the failing packages are executing `pytestCheckPhase` twice.

```bash
  ===================== 1219 passed, 100 warnings in 14.97s ======================
  Finished executing pytestCheckPhase
  pytestcachePhase
  pytestCheckPhase
  Executing pytestCheckPhase
  rm: cannot remove 'google': No such file or directory
```
