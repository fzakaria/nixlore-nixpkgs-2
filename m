From: "max-amb" <max-amb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nwg-look: init at v0.2.4
Date: Thu, 03 Aug 2023 06:45:11 +0000
Message-ID: <246601.rc1282721948@nixpkgs.nixlore.dev>
In-Reply-To: <246601.rc1282178627@nixpkgs.nixlore.dev>
References: <246601@nixpkgs.nixlore.dev> <246601.rc1282178627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246601#discussion_r1282721948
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

I do not believe that this would be very useful in this case as I have not found a way to inherit the correct variables to make the substitutions, it may be obvious but I have not found it.
