From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiltfive: init at 1.3.2
Date: Mon, 12 Jun 2023 01:25:02 +0000
Message-ID: <236695.rc1225992108@nixpkgs.nixlore.dev>
In-Reply-To: <236695.patch.af9c4bb62b94@nixpkgs.nixlore.dev>
References: <236695@nixpkgs.nixlore.dev> <236695.patch.af9c4bb62b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236695#discussion_r1225992108
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tiltfive.nix b/nixos/tests/tiltfive.nix
> @@ -0,0 +1,42 @@
> +import ./make-test-python.nix ({ pkgs, lib, ... }: {
> +  name = "tiltfive";
> +  meta = with lib.maintainers; { maintainers = [ q3k ]; };

```suggestion
  meta.maintainers = with lib.maintainers; [ q3k ];
```
