From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imapsync: 1.727 -> 2.200
Date: Mon, 26 Sep 2022 17:17:42 +0000
Message-ID: <190558.r1120633612@nixpkgs.nixlore.dev>
In-Reply-To: <190558@nixpkgs.nixlore.dev>
References: <190558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190558#pullrequestreview-1120633612
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This doesn't evaluate right now for me:

```
❯ ~/Projects/nixpkgs-prs imapsync → nix-build -A imapsync
error: undefined variable 'LWPUserAgent'

       at /home/ma27/Projects/nixpkgs-prs/pkgs/tools/networking/imapsync/default.nix:42:5:

           41|     JSONWebToken
           42|     LWPUserAgent
             |     ^
           43|     MailIMAPClient
(use '--show-trace' to show detailed location information)

```

Note: this is only reproducible with `allowAliases = false;`.
