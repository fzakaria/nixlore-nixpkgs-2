From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] segger-jlink: init at 794a, nrfconnect: init at 4.3.0, nrf-command-line-tools: init at 10.23.2
Date: Thu, 01 Feb 2024 09:31:26 +0000
Message-ID: <255185.rc1474108638@nixpkgs.nixlore.dev>
In-Reply-To: <255185.rc1461370491@nixpkgs.nixlore.dev>
References: <255185@nixpkgs.nixlore.dev> <255185.rc1461370491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255185#discussion_r1474108638
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19700,8 +19700,12 @@ with pkgs;
>      sdk = true;
>    };
>  
> +  nrf-command-line-tools = callPackage ../development/tools/misc/nrf-command-line-tools { };

Okay, thank you. I have moved the packages to their new location.
