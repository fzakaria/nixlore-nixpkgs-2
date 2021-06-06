From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] python3Packages.google-cloud-*: updates
Date: Sun, 06 Jun 2021 22:37:29 +0000
Message-ID: <126015.c855473836@nixpkgs.nixlore.dev>
In-Reply-To: <126015@nixpkgs.nixlore.dev>
References: <126015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126015#issuecomment-855473836
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that `pytestCheckPhase` is execute twice for some packages and fails for the second run (first seen in https://github.com/NixOS/nixpkgs/pull/115114).

```bash
  ====================== 1308 passed, 49 warnings in 28.11s ======================
  Finished executing pytestCheckPhase
  pytestcachePhase
  pytestCheckPhase
  Executing pytestCheckPhase
  rm: cannot remove 'google': No such file or directory
```
