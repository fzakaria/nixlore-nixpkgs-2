From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oath-toolkit: replace update script with nix-update
Date: Sun, 23 Oct 2022 22:57:10 +0000
Message-ID: <197439.c1288221523@nixpkgs.nixlore.dev>
In-Reply-To: <197439@nixpkgs.nixlore.dev>
References: <197439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197439#issuecomment-1288221523
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question. I thought nixpkgs-update uses nix-update under the hood, but I cannot verify that, because I cannot get it to run myself.
```nixpkgs-update: Maybe.fromJust: Nothing
CallStack (from HasCallStack):
  error, called at libraries/base/Data/Maybe.hs:148:21 in base:Data.Maybe
  fromJust, called at src/Utils.hs:306:12 in nixpkgs-update-0.4.0-1LZpx5N2l6q8e22qNSkACg:Utils```
