From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad: 1.3.5 -> 1.4.1
Date: Mon, 10 Oct 2022 23:10:50 +0000
Message-ID: <195428.rc991693944@nixpkgs.nixlore.dev>
In-Reply-To: <195428.patch.ed098f74e5af@nixpkgs.nixlore.dev>
References: <195428@nixpkgs.nixlore.dev> <195428.patch.ed098f74e5af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195428#discussion_r991693944
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9370,7 +9370,7 @@ with pkgs;
>  
>    noip = callPackage ../tools/networking/noip { };
>  
> -  nomad = nomad_1_3;
> +  nomad = nomad_1_4;

1.4 isn't the default yet so this line is fine.
