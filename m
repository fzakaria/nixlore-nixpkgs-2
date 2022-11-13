From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: Expose flutterDrv, patch directories for external use
Date: Sun, 13 Nov 2022 05:41:44 +0000
Message-ID: <200986.c1312644846@nixpkgs.nixlore.dev>
In-Reply-To: <200986@nixpkgs.nixlore.dev>
References: <200986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200986#issuecomment-1312644846
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was actually just about to file a bug about `fluffychat` which produces this error instead of building, wonder if it's related, since it's breaking on flutter? cc @mkg20001 

```
error: hash mismatch in fixed-output derivation '/nix/store/h4pc4zxns82zllgc2r68aabs2mlgwvrz-fluffychat-1.2.0-deps-flutter-v2.10.5-x86_64-linux.tar.gz.drv':
         specified: sha256-1PDX023WXRmRe/b1L+6Du91BvGwYNp3YATqYSQdPrRY=
            got:    sha256-9nQaxpStbb8obsTqeuQnzEORFB/r9soW43kNEeTpn2E=
```
