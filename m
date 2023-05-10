From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keter: 2.0 -> 2.1
Date: Wed, 10 May 2023 23:42:56 +0000
Message-ID: <225877.rc1190479714@nixpkgs.nixlore.dev>
In-Reply-To: <225877.patch.3f2f5bea9696@nixpkgs.nixlore.dev>
References: <225877@nixpkgs.nixlore.dev> <225877.patch.3f2f5bea9696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225877#discussion_r1190479714
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/keter.nix b/nixos/tests/keter.nix
> @@ -1,42 +1,43 @@
> [...]
> -  port = 81;
> -in
> -{
> -  name = "keter";
> -  meta = with pkgs.lib.maintainers; {
> -    maintainers = [ jappie ];
> -  };
> +  let

Please keep the reformatting in another commit next time.
