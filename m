From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdecrypt: init at 4.8
Date: Mon, 03 Apr 2023 17:12:43 +0000
Message-ID: <224383.rc1156235188@nixpkgs.nixlore.dev>
In-Reply-To: <224383.rc1155556961@nixpkgs.nixlore.dev>
References: <224383@nixpkgs.nixlore.dev> <224383.rc1155556961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224383#discussion_r1156235188
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39808,4 +39808,6 @@ with pkgs;
>    zf = callPackage ../tools/misc/zf { };
>  
>    isolate = callPackage ../tools/security/isolate { };
> +
> +  cdecrypt = callPackage ../development/tools/cdecrypt { };

Moved into the "Development"-ish area, though I confess I don't see the existing pattern present there.
