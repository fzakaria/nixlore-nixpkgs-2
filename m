From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CertDump: init at 2023-07-12
Date: Fri, 11 Aug 2023 12:33:07 +0000
Message-ID: <243921.rc1291285038@nixpkgs.nixlore.dev>
In-Reply-To: <243921.rc1291153630@nixpkgs.nixlore.dev>
References: <243921@nixpkgs.nixlore.dev> <243921.rc1291153630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243921#discussion_r1291285038
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6776,6 +6776,8 @@ with pkgs;
>    code-browser-gtk2 = callPackage ../applications/editors/code-browser { withGtk2 = true; };
>    code-browser-gtk = callPackage ../applications/editors/code-browser { withGtk3 = true; };
>  
> +  CertDump = callPackage ../tools/security/CertDump { };

I mean, I would be interested in the line on that because I don't find it in the manual.
