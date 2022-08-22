From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinentry-mac: 0.9.4 -> 1.1.1.1
Date: Mon, 22 Aug 2022 11:24:31 +0000
Message-ID: <176203.r1080301999@nixpkgs.nixlore.dev>
In-Reply-To: <176203@nixpkgs.nixlore.dev>
References: <176203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176203#pullrequestreview-1080301999
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Built with `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 176203 -p pinentry_mac"`

And tested with: `echo GETPIN | results/pinentry_mac/Applications/pinentry-mac.app/Contents/MacOS/pinentry-mac`

The first time I ran this I got:

```
bash: cho: command not found            
OK Pleased to meet you
```

Not sure what that was about but it did not reoccur.

Carrying binaries in Nixpkgs isn't great but until something like xib2nib becomes capable of generating the nibs for this I don't really see a good alternative.

Reviewed-by: toonn <toonn@users.noreply.github.com>
