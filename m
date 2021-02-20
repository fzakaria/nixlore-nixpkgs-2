From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make derivation fix error message on missing pname or version
Date: Sat, 20 Feb 2021 23:09:02 +0000
Message-ID: <113774.c782763190@nixpkgs.nixlore.dev>
In-Reply-To: <113774@nixpkgs.nixlore.dev>
References: <113774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113774#issuecomment-782763190
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need to add a information which package did not pass the check:

```
nix-env did not evaluate cleanly:
 ["trace: Derivation needs a pname and a version", "trace: Derivation needs a pname and a version"]
```
