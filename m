From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlt: Add rubberband support
Date: Thu, 17 Nov 2022 18:06:29 +0000
Message-ID: <201659.c1319014341@nixpkgs.nixlore.dev>
In-Reply-To: <201659@nixpkgs.nixlore.dev>
References: <201659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201659#issuecomment-1319014341
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `default.nix` I tested as:

```
$ nix build .#mlt

$ ./result/bin/melt --version
melt 6.26.0
[...]

$ ./result/bin/melt -query "filters" | grep rbpitch
  - rbpitch
```
