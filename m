From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: speechd reports no voices for festival lite
Date: Fri, 13 Jan 2023 09:10:09 +0000
Message-ID: <153467.c1381514003@nixpkgs.nixlore.dev>
In-Reply-To: <153467@nixpkgs.nixlore.dev>
References: <153467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153467#issuecomment-1381514003
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to work now:
```console
❯ env $(nix-build -A speechd --no-out-link)/bin/spd-say -o flite -L
                     NAME                 LANGUAGE                  VARIANT
                    kal16                       en                     none
```
I think we can close this issue.
