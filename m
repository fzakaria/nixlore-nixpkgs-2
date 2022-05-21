From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Sat, 21 May 2022 23:33:05 +0000
Message-ID: <162484.rc878771824@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc875970629@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc875970629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r878771824
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/keter.nix b/nixos/tests/keter.nix
> @@ -0,0 +1,32 @@
> +import ./make-test-python.nix ({ pkgs, ... }: {
> +  name = "keter";
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ jappie ];

Huh, I searched for `japple` instead of `jappie` (^:
