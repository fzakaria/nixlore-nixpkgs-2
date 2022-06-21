From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cve-bin-tool: 3.0 -> 3.1.1
Date: Tue, 21 Jun 2022 13:14:21 +0000
Message-ID: <178406.rc902604170@nixpkgs.nixlore.dev>
In-Reply-To: <178406.rc902382778@nixpkgs.nixlore.dev>
References: <178406@nixpkgs.nixlore.dev> <178406.rc902382778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178406#discussion_r902604170
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cve-bin-tool/default.nix b/pkgs/tools/security/cve-bin-tool/default.nix
> @@ -65,7 +67,11 @@ buildPythonApplication rec {
>      cchardet
>      # needed by brotlipy
>      pillow
> -  ];
> +  ] ++ (with pythonPackages; [

thanks! I thought I tried without pythonPackages, I may have done wrong first.
