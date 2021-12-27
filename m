From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: Add settings option
Date: Mon, 27 Dec 2021 17:29:55 +0000
Message-ID: <152029.c1001669001@nixpkgs.nixlore.dev>
In-Reply-To: <152029@nixpkgs.nixlore.dev>
References: <152029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152029#issuecomment-1001669001
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I'm not a big fan of the merging of the config, would be nice if that could be controlled by a option.

That's easy enough, by conditionally always `cp`-ing the config over. That would still keep the promise of checking the configuration while building due to the [check phase](https://github.com/NixOS/nixpkgs/pull/152029/files#diff-ccdc8494496fa82e2c07274c6267d2339b7f5223c89a36762cd1c59e2deec32aR23) for the config file. I'll edit the PR in a few minutes, just a bit busy right now.
