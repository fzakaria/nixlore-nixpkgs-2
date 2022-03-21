From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: 0.9.17 -> 0.9.18
Date: Mon, 21 Mar 2022 18:22:01 +0000
Message-ID: <165143.c1074260673@nixpkgs.nixlore.dev>
In-Reply-To: <165143@nixpkgs.nixlore.dev>
References: <165143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165143#issuecomment-1074260673
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new way of passing the git hash as an environment variable works as expected:

```
❯ polkadot --version
polkadot 0.9.18-ef71ed8-x86_64-linux-gnu
```
