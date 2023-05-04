From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qc: init at 0.0.4
Date: Thu, 04 May 2023 07:20:23 +0000
Message-ID: <229827.rc1184633819@nixpkgs.nixlore.dev>
In-Reply-To: <229827.rc1184627932@nixpkgs.nixlore.dev>
References: <229827@nixpkgs.nixlore.dev> <229827.rc1184627932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229827#discussion_r1184633819
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40231,4 +40231,6 @@ with pkgs;
>    zf = callPackage ../tools/misc/zf { };
>  
>    isolate = callPackage ../tools/security/isolate { };
> +
> +  qc = callPackage ../development/tools/qc { };

Thank you, I moved it.
