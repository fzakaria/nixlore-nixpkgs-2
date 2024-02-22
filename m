From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cura: 4.12.1 -> 5.1.0
Date: Thu, 22 Feb 2024 13:47:21 +0000
Message-ID: <189042.c1959485601@nixpkgs.nixlore.dev>
In-Reply-To: <189042@nixpkgs.nixlore.dev>
References: <189042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189042#issuecomment-1959485601
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the PR with:

```bash
gh pr checkout 189042
nix-build -A cura
./result/bin/cura
```

Looks quite good to me:

![image](https://github.com/NixOS/nixpkgs/assets/1798101/e5c76473-4b0c-49b6-a425-e8fd13bac01e)
