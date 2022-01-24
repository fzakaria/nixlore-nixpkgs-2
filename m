From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add `system.build.`{`toplevel`,`installBootLoader`}, improve error message
Date: Mon, 24 Jan 2022 15:30:52 +0000
Message-ID: <156503.rc790858660@nixpkgs.nixlore.dev>
In-Reply-To: <156503.rc790770272@nixpkgs.nixlore.dev>
References: <156503@nixpkgs.nixlore.dev> <156503.rc790770272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156503#discussion_r790858660
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -470,6 +470,18 @@ rec {
>        nestedTypes.elemType = elemType;
>      };
>  
> +    unique = { message }: type: mkOptionType rec {

I think it's ok not to deprecate or not deprecate yet.
