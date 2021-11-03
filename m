From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: Install git credential helper without an option
Date: Wed, 03 Nov 2021 12:45:34 +0000
Message-ID: <144408.rc741900126@nixpkgs.nixlore.dev>
In-Reply-To: <144408.patch.4d6c9e246c50@nixpkgs.nixlore.dev>
References: <144408@nixpkgs.nixlore.dev> <144408.patch.4d6c9e246c50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144408#discussion_r741900126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rbw/default.nix b/pkgs/tools/security/rbw/default.nix
> @@ -83,7 +80,7 @@ rustPlatform.buildRustPackage rec {
>      cp bin/rbw-rofi $out/bin
>    '' + lib.optionalString withPass ''
>      cp bin/pass-import $out/bin
> -  '' + lib.optionalString withGitCredential ''
> +  '' + ''
>      cp bin/git-credential-rbw $out/bin

Why not move that to line 76?
