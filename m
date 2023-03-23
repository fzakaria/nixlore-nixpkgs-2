From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy-sh: 2.1.2 -> 2.1.2
Date: Thu, 23 Mar 2023 11:08:56 +0000
Message-ID: <222663.c1480997315@nixpkgs.nixlore.dev>
In-Reply-To: <222663@nixpkgs.nixlore.dev>
References: <222663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222663#issuecomment-1480997315
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to update `ntfy-sh` to 2.2.0, but failed so far. Apparently @r-ryantm also fails. :)
`nix-update` fails with the following error, which I haven't been able to fix yet:
```
nix_update.errors.UpdateError: empty hash when trying to update ntfy-sh.go-modules
```
This PR specifically doesn't seem very useful as it is, because the current build of 2.1.2 works just fine.
