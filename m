From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nscd: add option to use nsncd, init nsncd
Date: Fri, 21 Oct 2022 09:16:18 +0000
Message-ID: <196917.rc1001564778@nixpkgs.nixlore.dev>
In-Reply-To: <196917.patch.a86e080fa463@nixpkgs.nixlore.dev>
References: <196917@nixpkgs.nixlore.dev> <196917.patch.a86e080fa463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196917#discussion_r1001564778
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nscd.nix b/nixos/tests/nscd.nix
> @@ -21,10 +21,31 @@ in
>        192.0.2.1 somehost.test
>      '';
>  
> +    systemd.services.sockdump = {

maybe `sockdump-nscd`, since this runs it on the `nscd` socket?
