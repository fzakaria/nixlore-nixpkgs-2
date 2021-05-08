From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing-python.nix: Add skipFormatter
Date: Sat, 08 May 2021 15:08:53 +0000
Message-ID: <122197.rc628761505@nixpkgs.nixlore.dev>
In-Reply-To: <122197.rc628758316@nixpkgs.nixlore.dev>
References: <122197@nixpkgs.nixlore.dev> <122197.rc628758316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122197#discussion_r628761505
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -158,7 +160,7 @@ rec {
>              mkdir -p $out/bin
>  
>              echo -n "$testScript" > $out/test-script

@roberth: Gave this a shot as well here: https://github.com/NixOS/nixpkgs/pull/122201
