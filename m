From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-sam-cli: 1.6.2 -> 1.14.0
Date: Sat, 30 Jan 2021 11:51:23 +0000
Message-ID: <104782.rc567236545@nixpkgs.nixlore.dev>
In-Reply-To: <104782.rc563207157@nixpkgs.nixlore.dev>
References: <104782@nixpkgs.nixlore.dev> <104782.rc563207157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104782#discussion_r567236545
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
> @@ -4,54 +4,15 @@
> [...]
> -      });
> -    };
> -  };
> -
> -in
> -
> -with py.pkgs;
> +with python3.pkgs;

I admit I simply replaced the with call as no more override was needed
