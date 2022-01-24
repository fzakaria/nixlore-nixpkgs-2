From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add `system.build.`{`toplevel`,`installBootLoader`}, improve error message
Date: Mon, 24 Jan 2022 14:00:46 +0000
Message-ID: <156503.rc790770272@nixpkgs.nixlore.dev>
In-Reply-To: <156503.patch.ba3e91ed43c0@nixpkgs.nixlore.dev>
References: <156503@nixpkgs.nixlore.dev> <156503.patch.ba3e91ed43c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156503#discussion_r790770272
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -470,6 +470,18 @@ rec {
>        nestedTypes.elemType = elemType;
>      };
>  
> +    unique = { message }: type: mkOptionType rec {

Same question: shouldn't this replace `uniq`?
