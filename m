From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] segger-jlink: init at 794a, nrfconnect: init at 4.3.0, nrf-command-line-tools: init at 10.23.2
Date: Mon, 22 Jan 2024 05:38:20 +0000
Message-ID: <255185.rc1461370491@nixpkgs.nixlore.dev>
In-Reply-To: <255185@nixpkgs.nixlore.dev>
References: <255185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255185#discussion_r1461370491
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

I think these maybe should go to `pkgs/by-name` now.
