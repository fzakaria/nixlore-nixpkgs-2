From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdecrypt: init at 4.8
Date: Tue, 04 Apr 2023 09:39:36 +0000
Message-ID: <224383.rc1156993452@nixpkgs.nixlore.dev>
In-Reply-To: <224383.rc1155556961@nixpkgs.nixlore.dev>
References: <224383@nixpkgs.nixlore.dev> <224383.rc1155556961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224383#discussion_r1156993452
X-GitHub-Login: fabaff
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

Unfortunately it's a no longer a real order or a grouping pattern which make sense.
