From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsv: init at 0.101.0
Date: Sun, 06 Aug 2023 12:05:44 +0000
Message-ID: <230684.rc1285209034@nixpkgs.nixlore.dev>
In-Reply-To: <230684.patch.b20744d064e6@nixpkgs.nixlore.dev>
References: <230684@nixpkgs.nixlore.dev> <230684.patch.b20744d064e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230684#discussion_r1285209034
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11606,6 +11606,8 @@ with pkgs;
>  
>    qscintilla-qt4 = callPackage ../development/libraries/qscintilla-qt4 { };
>  
> +  qsv = callPackage ../tools/text/qsv { };

The letter `s` comes after the letter `r`. Please add this entry at the right place.
