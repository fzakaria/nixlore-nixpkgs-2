From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.canals: init at 0.2.2
Date: Sat, 08 Jul 2023 17:51:37 +0000
Message-ID: <242175.c1627439465@nixpkgs.nixlore.dev>
In-Reply-To: <242175@nixpkgs.nixlore.dev>
References: <242175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242175#issuecomment-1627439465
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested adding the following seems to do the trick:

```
disabledTestPaths = [
  # requires internet connection to mermaid.ink
  "test/pipelines/integration"
];
```
