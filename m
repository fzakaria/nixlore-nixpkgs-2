From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fakeroute: 0.2 -> 0.3
Date: Sun, 18 Jun 2023 01:40:06 +0000
Message-ID: <238347.rc1233171663@nixpkgs.nixlore.dev>
In-Reply-To: <238347.patch.1761cbc88b50@nixpkgs.nixlore.dev>
References: <238347@nixpkgs.nixlore.dev> <238347.patch.1761cbc88b50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238347#discussion_r1233171663
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fakeroute.nix b/nixos/tests/fakeroute.nix
> @@ -0,0 +1,24 @@
> +import ./make-test-python.nix ({ pkgs, ...} : {

```suggestion
import ./make-test-python.nix ({ lib, pkgs, ...} : {
```
