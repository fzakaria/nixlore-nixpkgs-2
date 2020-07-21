From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Tue, 21 Jul 2020 17:52:19 +0000
Message-ID: <89775.rc458282264@nixpkgs.nixlore.dev>
In-Reply-To: <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev> <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#discussion_r458282264
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/generated/packages.nix b/pkgs/development/mobile/androidenv/generated/packages.nix
> @@ -1132,145 +1135,96 @@
>      };
>    };
>    
> -  "emulator"."30.0.3".linux = {
> +  "emulator"."30.0.16".macosx = {

I think this is a mistake? should be 
```suggestion
  "emulator"."30.0.16".linux = {
```
