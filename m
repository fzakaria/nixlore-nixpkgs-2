From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s5: init at 0.1.12
Date: Tue, 08 Mar 2022 14:47:02 +0000
Message-ID: <163136.rc821735004@nixpkgs.nixlore.dev>
In-Reply-To: <163136.patch.d06ff9a1e11a@nixpkgs.nixlore.dev>
References: <163136@nixpkgs.nixlore.dev> <163136.patch.d06ff9a1e11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163136#discussion_r821735004
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34728,4 +34728,6 @@ with pkgs;
>    honeytail = callPackage ../servers/tracing/honeycomb/honeytail { };
>  
>    honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
> +
> +  s5 = callPackage ../tools/security/s5 { };

Location seems off. The list is no longer really alphabetically. I see it more near `subfinder`.
