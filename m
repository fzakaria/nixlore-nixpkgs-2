From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nativeCheckInputs
Date: Tue, 03 Jan 2023 19:22:33 +0000
Message-ID: <206742.rc1060886806@nixpkgs.nixlore.dev>
In-Reply-To: <206742.rc1059780949@nixpkgs.nixlore.dev>
References: <206742@nixpkgs.nixlore.dev> <206742.rc1059780949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206742#discussion_r1060886806
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix b/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix
> @@ -48,7 +49,8 @@ let
>      # Run tests after install, at which point we've done all TCLLIBPATH setup
>      doCheck = false;
>      doInstallCheck = attrs.doCheck or ((attrs ? doInstallCheck) && attrs.doInstallCheck);

done
