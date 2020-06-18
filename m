From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: execute a single lego command
Date: Thu, 18 Jun 2020 15:02:28 +0000
Message-ID: <91042.rc442295552@nixpkgs.nixlore.dev>
In-Reply-To: <91042.rc442289268@nixpkgs.nixlore.dev>
References: <91042@nixpkgs.nixlore.dev> <91042.rc442289268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91042#discussion_r442295552
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -363,6 +376,7 @@ in
>                          '';
>                        in
>                          "+${script}";
> +                    Restart = "on-failure";

You are probably right.

I was trying to do best effort to compensate for something in Lego (that I do not understand https://github.com/go-acme/lego/issues/1192). But it is just one particular case of failure.
