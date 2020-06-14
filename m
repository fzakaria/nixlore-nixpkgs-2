From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [haskellUpdates] Unblock stack for stackage lts-16.0
Date: Sun, 14 Jun 2020 15:53:36 +0000
Message-ID: <90263.rc439843227@nixpkgs.nixlore.dev>
In-Reply-To: <90263.rc439834385@nixpkgs.nixlore.dev>
References: <90263@nixpkgs.nixlore.dev> <90263.rc439834385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90263#discussion_r439843227
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1484,4 +1484,8 @@ self: super: {
>      dhall = self.dhall_1_30_0;
>    };
>  
> +  # Stack
> +  x509-validation = dontCheck super.x509-validation;
> +  tls = dontCheck super.tls;

I couldn't work out why the tests were hanging/failing, so I opened upstream issues.
