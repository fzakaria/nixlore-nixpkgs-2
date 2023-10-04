From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/bit-representation: init
Date: Wed, 04 Oct 2023 17:42:28 +0000
Message-ID: <258834.rc1346244838@nixpkgs.nixlore.dev>
In-Reply-To: <258834.patch.07f43434a40a@nixpkgs.nixlore.dev>
References: <258834@nixpkgs.nixlore.dev> <258834.patch.07f43434a40a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258834#discussion_r1346244838
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -45,6 +45,7 @@ let
>      generators = callLibs ./generators.nix;
>  
>      # misc
> +    bit-representation = callLibs ./bit-representation.nix;

asciibetical ordering
