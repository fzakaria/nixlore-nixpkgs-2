From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keter: 2.0 -> 2.1
Date: Wed, 03 May 2023 13:41:41 +0000
Message-ID: <225877.rc1183706190@nixpkgs.nixlore.dev>
In-Reply-To: <225877.patch.3f2f5bea9696@nixpkgs.nixlore.dev>
References: <225877@nixpkgs.nixlore.dev> <225877.patch.3f2f5bea9696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225877#discussion_r1183706190
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/keter.nix b/nixos/tests/keter.nix
> @@ -18,6 +18,7 @@ in
>            host = "*4";
>            inherit port;
>          }];
> +        rotate-logs= false;

```suggestion
        rotate-logs = false;
```
