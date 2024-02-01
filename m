From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] segger-jlink: init at 794a, nrfconnect: init at 4.3.0, nrf-command-line-tools: init at 10.23.2
Date: Thu, 01 Feb 2024 08:50:34 +0000
Message-ID: <255185.rc1474038541@nixpkgs.nixlore.dev>
In-Reply-To: <255185.rc1461370491@nixpkgs.nixlore.dev>
References: <255185@nixpkgs.nixlore.dev> <255185.rc1461370491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255185#discussion_r1474038541
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19700,8 +19700,12 @@ with pkgs;
>      sdk = true;
>    };
>  
> +  nrf-command-line-tools = callPackage ../development/tools/misc/nrf-command-line-tools { };

Yeah, I think so. There's [RFC 140](https://github.com/NixOS/rfcs/pull/140) that details the move, but there's a shorter description at [`pkgs/by-name/README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md). I think after #275539, this should've become mandatory for new packages, but the pipeline might not have triggered on it since the last push was before this was merged.
