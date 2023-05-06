From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarsi: init at 0.1.0
Date: Sat, 06 May 2023 13:59:00 +0000
Message-ID: <227619.rc1186701510@nixpkgs.nixlore.dev>
In-Reply-To: <227619.rc1175134462@nixpkgs.nixlore.dev>
References: <227619@nixpkgs.nixlore.dev> <227619.rc1175134462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227619#discussion_r1186701510
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40060,4 +40060,6 @@ with pkgs;
>    zf = callPackage ../tools/misc/zf { };
>  
>    isolate = callPackage ../tools/security/isolate { };
> +
> +  yarsi = callPackage ../tools/misc/yarsi { };

Why is everyone with this incomprehensible kink?
