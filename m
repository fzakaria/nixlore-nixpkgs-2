From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keter: 2.0 -> 2.1
Date: Wed, 10 May 2023 22:51:13 +0000
Message-ID: <225877.rc1190456669@nixpkgs.nixlore.dev>
In-Reply-To: <225877.rc1183706190@nixpkgs.nixlore.dev>
References: <225877@nixpkgs.nixlore.dev> <225877.rc1183706190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225877#discussion_r1190456669
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/keter.nix b/nixos/tests/keter.nix
> @@ -18,6 +18,7 @@ in
>            host = "*4";
>            inherit port;
>          }];
> +        rotate-logs= false;

yeah, I fucked up, I didn't realize this was a seperate file, turns out it never had been formatted, so the diff is a bit larger now.
