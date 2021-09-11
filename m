From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: remove bricewge
Date: Sat, 11 Sep 2021 22:44:48 +0000
Message-ID: <137088.rc706700168@nixpkgs.nixlore.dev>
In-Reply-To: <137088.patch.a49177e0ce2a@nixpkgs.nixlore.dev>
References: <137088@nixpkgs.nixlore.dev> <137088.patch.a49177e0ce2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137088#discussion_r706700168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/drone-cli/default.nix b/pkgs/development/tools/continuous-integration/drone-cli/default.nix
> @@ -21,7 +21,7 @@ buildGoModule rec {
>    };
>  
>    meta = with lib; {
> -    maintainers = with maintainers; [ bricewge ];
> +    maintainers = with maintainers; [ ];

@Mic92 do you use this tool maybe?
