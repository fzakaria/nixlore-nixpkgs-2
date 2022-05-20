From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: Fix CLI clamav programs not finding configuration files
Date: Fri, 20 May 2022 12:38:29 +0000
Message-ID: <173619.rc878100200@nixpkgs.nixlore.dev>
In-Reply-To: <173619.rc877355927@nixpkgs.nixlore.dev>
References: <173619@nixpkgs.nixlore.dev> <173619.rc877355927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173619#discussion_r878100200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/clamav/default.nix b/pkgs/tools/security/clamav/default.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    # Flaky test, remove this when https://github.com/Cisco-Talos/clamav/issues/343 is fixed

That was in combination with the other comment.
