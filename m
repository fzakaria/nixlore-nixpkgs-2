From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/seatd: init
Date: Sat, 26 Aug 2023 01:36:21 +0000
Message-ID: <251162.rc1306283470@nixpkgs.nixlore.dev>
In-Reply-To: <251162.patch.8e1523176509@nixpkgs.nixlore.dev>
References: <251162@nixpkgs.nixlore.dev> <251162.patch.8e1523176509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251162#discussion_r1306283470
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/seatd.nix b/nixos/tests/seatd.nix
> @@ -0,0 +1,53 @@
> [...]
> +    '';
> +  };
> +in
> +{
> +  name = "seatd";
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ sinanmohd ];
> +  };

Could probably write this a bit easier, if you import `lib` as well as pkgs on line 1

```suggestion
  meta.maintainers = with lib.maintainers; [ sinanmohd ];
```
