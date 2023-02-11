From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lhapdf: fix python module on darwin
Date: Sat, 11 Feb 2023 23:57:46 +0000
Message-ID: <215879.c1426901861@nixpkgs.nixlore.dev>
In-Reply-To: <215879@nixpkgs.nixlore.dev>
References: <215879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215879#issuecomment-1426901861
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding

```
  preCheck = ''
    export HOME=$(mktemp -d)
  '';
```

to `seaborn` allows it to build too.
