From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.VST: also build and install floyd.io_events
Date: Wed, 28 Jul 2021 17:52:16 +0000
Message-ID: <131828.c888504297@nixpkgs.nixlore.dev>
In-Reply-To: <131828@nixpkgs.nixlore.dev>
References: <131828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131828#issuecomment-888504297
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/nixpkgs]$ echo $COQPATH
/nix/store/sjj4yqvvzy2y21ix5wcsk6m66ql8xq4v-coq8.13-VST-2.8/lib/coq/8.13/user-contrib/:/nix/store/dmhi46x30zhj08fwgrw73bkfqa0cb35w-coq8.13-flocq-3.3.1/lib/coq/8.13/user-contrib/:/nix/store/d7zwlc270j1xw7hyyl3fn5pgig9gahwk-coq8.13-compcert-3.9-lib/lib/coq/8.13/user-contrib/

[nix-shell:~/nixpkgs]$ coqtop
Welcome to Coq 8.13.2 (January 1980)

Coq < Require Import VST.floyd.io_events.
Toplevel input, characters 0-35:
> Require Import VST.floyd.io_events.
> ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Error: Cannot load ExtLib.Core.Any: no physical path bound to ExtLib.Core
```
