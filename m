From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargate-libcds: init at 1.0.0
Date: Tue, 09 Nov 2021 15:49:41 +0000
Message-ID: <145157.rc745751275@nixpkgs.nixlore.dev>
In-Reply-To: <145157.patch.37e6fd602685@nixpkgs.nixlore.dev>
References: <145157@nixpkgs.nixlore.dev> <145157.patch.37e6fd602685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145157#discussion_r745751275
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18110,6 +18110,8 @@ with pkgs;
>    #FIXME: temporary attribute
>    libssh2_1_10 = callPackage ../development/libraries/libssh2/1_10.nix { };
>  
> +  stargate-libcds = callPackage ../development/libraries/stargate-libcds { };

please sort it again since name was changed to `stargate-`
