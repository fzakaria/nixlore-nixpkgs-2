From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell and lorri interact badly with vulkan-validation-layers
Date: Mon, 08 Jun 2020 19:56:41 +0000
Message-ID: <89816.c640853550@nixpkgs.nixlore.dev>
In-Reply-To: <89816@nixpkgs.nixlore.dev>
References: <89816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89816#issuecomment-640853550
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually `addToSearchPath` should do it:

```
addToSearchPath XDG_DATA_DIRS @out@/share
export XDG_DATA_DIRS
```
