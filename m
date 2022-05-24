From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] archivy: simplify expression
Date: Tue, 24 May 2022 04:44:53 +0000
Message-ID: <174227.c1135402001@nixpkgs.nixlore.dev>
In-Reply-To: <174227@nixpkgs.nixlore.dev>
References: <174227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174227#issuecomment-1135402001
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Transitive failure because of shapely:

```
❯ nix log /nix/store/p78nf2p96cqf9yriljyvbisrlq9bzxbb-python3.9-Shapely-1.8.2.drv | ix
http://ix.io/3YtM
```
