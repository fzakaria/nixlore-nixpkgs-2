From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nrf-command-line-tools: init at 10.16.0 , segger-jlink: init at 7.66
Date: Thu, 23 Jun 2022 13:27:47 +0000
Message-ID: <178667.rc905022326@nixpkgs.nixlore.dev>
In-Reply-To: <178667.rc904926188@nixpkgs.nixlore.dev>
References: <178667@nixpkgs.nixlore.dev> <178667.rc904926188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178667#discussion_r905022326
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/segger-jlink/default.nix b/pkgs/development/tools/misc/segger-jlink/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    # Install all files to JLink first
> +    mkdir -p $out/JLink
> +    cp -r * $out/JLink

this was inherited from the PR I forked from. I agree with you, I will just put the binaries directly into /bin instead of symlinking.
