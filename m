From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] molecule: init at 5.1.0, python310Packages.molecule-plugins: init at 23.4.1
Date: Tue, 04 Jul 2023 10:55:12 +0000
Message-ID: <241313.rc1251865540@nixpkgs.nixlore.dev>
In-Reply-To: <241313.rc1251863919@nixpkgs.nixlore.dev>
References: <241313@nixpkgs.nixlore.dev> <241313.rc1251863919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241313#discussion_r1251865540
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6455,6 +6455,10 @@ self: super: with self; {
>  
>    mohawk = callPackage ../development/python-modules/mohawk { };
>  
> +  molecule = callPackage ../development/python-modules/molecule { };

Well, upstream lists this:

![image](https://github.com/NixOS/nixpkgs/assets/9713907/4c39409c-78dc-423c-bc00-b30482e00645)

So I would guess yes.
