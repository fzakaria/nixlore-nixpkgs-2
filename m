From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] atuin: 12.0.0 -> 13.0.1
Date: Wed, 01 Mar 2023 10:14:09 +0000
Message-ID: <218841.rc1121466043@nixpkgs.nixlore.dev>
In-Reply-To: <218841.patch.0965756ffc55@nixpkgs.nixlore.dev>
References: <218841@nixpkgs.nixlore.dev> <218841.patch.0965756ffc55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218841#discussion_r1121466043
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/atuin/default.nix b/pkgs/tools/misc/atuin/default.nix
> @@ -41,6 +52,6 @@ rustPlatform.buildRustPackage rec {
>      description = "Replacement for a shell history which records additional commands context with optional encrypted synchronization between machines";
>      homepage = "https://github.com/ellie/atuin";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ onsails SuperSandro2000 sciencentistguy ];
> +    maintainers = with maintainers; [ onsails SuperSandro2000 sciencentistguy _0x4A6F ];

```suggestion
    maintainers = with maintainers; [ SuperSandro2000 sciencentistguy _0x4A6F ];
```
Lets try to keep maintainers not to big.
onsails did the initial commit and since that no commits, should be fine to drop. scientistguy is contributing upstream, so fine to keep.
