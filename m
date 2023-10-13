From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Fri, 13 Oct 2023 21:32:06 +0000
Message-ID: <260006.rc1358867134@nixpkgs.nixlore.dev>
In-Reply-To: <260006.rc1358086858@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.rc1358086858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1358867134
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -1,885 +1,659 @@
> [...]
> +  ];
> 
> -    http_files = mkOption {
> -      type = types.bool;
> -      default = true;
> -      description = lib.mdDoc "Serve static files from a directory over HTTP";
> -    };
> +  # interface

i thought that was a nice convention for new people but yeah... whatever 🤷‍♂️
