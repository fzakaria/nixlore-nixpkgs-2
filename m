From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.sniprun: init at 1.1.2
Date: Wed, 19 Jan 2022 17:50:40 +0000
Message-ID: <155682.rc788000397@nixpkgs.nixlore.dev>
In-Reply-To: <155682.patch.d8d6c4dabecd@nixpkgs.nixlore.dev>
References: <155682@nixpkgs.nixlore.dev> <155682.patch.d8d6c4dabecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155682#discussion_r788000397
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -536,6 +543,43 @@ self: super: {
>      dependencies = with self; [ skim ];
>    });
>  
> +  sniprun =

I didn't add `michaelb/sniprun` to `vim-plugin-names` because it should NOT be there.

It requires to update the sha256 hashes of sniprun to update other plugins, which makes maintaining other plugins so complex.
