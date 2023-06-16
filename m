From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: add tests
Date: Fri, 16 Jun 2023 01:58:24 +0000
Message-ID: <237933.rc1231700437@nixpkgs.nixlore.dev>
In-Reply-To: <237933.patch.fd800d851f46@nixpkgs.nixlore.dev>
References: <237933@nixpkgs.nixlore.dev> <237933.patch.fd800d851f46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237933#discussion_r1231700437
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qownnotes.nix b/nixos/tests/qownnotes.nix
> @@ -0,0 +1,72 @@
> +import ./make-test-python.nix ({ pkgs, ...} :

```suggestion
import ./make-test-python.nix ({ lib, pkgs, ...} :
```
