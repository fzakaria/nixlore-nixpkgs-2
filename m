From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/dendrite: init
Date: Thu, 13 May 2021 19:57:53 +0000
Message-ID: <121777.rc632067440@nixpkgs.nixlore.dev>
In-Reply-To: <121777.rc631958170@nixpkgs.nixlore.dev>
References: <121777@nixpkgs.nixlore.dev> <121777.rc631958170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121777#discussion_r632067440
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dendrite/default.nix b/pkgs/servers/dendrite/default.nix
> @@ -13,6 +13,8 @@ buildGoModule rec {
>  
>    vendorSha256 = "1l1wydvi0yalas79cvhrqg563cvs57hg9rv6qnkw879r6smb2x1n";
>  
> +  passthru.tests = nixosTests.dendrite;

You're right, but most of them do it correctly, i.e. as documented: https://nixos.org/manual/nixpkgs/unstable/#var-meta-tests.
