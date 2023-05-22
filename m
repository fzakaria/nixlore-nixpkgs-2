From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] added epub2txt2
Date: Mon, 22 May 2023 08:16:38 +0000
Message-ID: <233342.rc1200130751@nixpkgs.nixlore.dev>
In-Reply-To: <233342.patch.18ca51617f8c@nixpkgs.nixlore.dev>
References: <233342@nixpkgs.nixlore.dev> <233342.patch.18ca51617f8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233342#discussion_r1200130751
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40548,4 +40548,6 @@ with pkgs;
>    isolate = callPackage ../tools/security/isolate { };
>  
>    reindeer = callPackage ../development/tools/reindeer { };
> +
> +  epub2txt2 = callPackage ../tools/text/epub2txt2 { };

Keep the file roughly alphabetically sorted.
