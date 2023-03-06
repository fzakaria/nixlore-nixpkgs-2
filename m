From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] colima: patch `sw_vers` on darwin
Date: Mon, 06 Mar 2023 09:02:22 +0000
Message-ID: <219807.rc1126114987@nixpkgs.nixlore.dev>
In-Reply-To: <219807.rc1126110412@nixpkgs.nixlore.dev>
References: <219807@nixpkgs.nixlore.dev> <219807.rc1126110412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219807#discussion_r1126114987
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -31,7 +32,7 @@ buildGoModule rec {
>      '';
>    };
>  
> -  nativeBuildInputs = [ installShellFiles makeWrapper ];
> +  nativeBuildInputs = [ installShellFiles makeWrapper darwin.DarwinTools ];

Yeah, I realised it just after pushing and corrected it now.
