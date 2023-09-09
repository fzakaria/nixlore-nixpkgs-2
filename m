From: "max-amb" <max-amb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nwg-look: init at v0.2.4
Date: Sat, 09 Sep 2023 04:57:37 +0000
Message-ID: <247157.rc1320483233@nixpkgs.nixlore.dev>
In-Reply-To: <247157.rc1319525458@nixpkgs.nixlore.dev>
References: <247157@nixpkgs.nixlore.dev> <247157.rc1319525458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247157#discussion_r1320483233
X-GitHub-Login: max-amb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-look/default.nix b/pkgs/applications/misc/nwg-look/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    url = "https://github.com/nwg-piotr/nwg-look";
> +    rev = "f0f9f7278d7cbaa85862ad9a0ab42886c5938d61";
> +    hash = "sha256-wUI58qYkVYgES87HQ4octciDlOJ10oJldbUkFgxRUd4=";
> +  };
> +
> +  vendorHash = "sha256-dev+TV6FITd29EfknwHDNI0gLao7gsC95Mg+3qQs93E=";
> +
> +  patches = [ ./fix-paths.patch ];

I have not used fetchpatch due to the patch being quite simple and it is not currently hosted on github, I think the comment details it well enough but let me know!
