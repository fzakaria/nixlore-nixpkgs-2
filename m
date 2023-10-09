From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscilloscope-terminal: init at pre-release 0.1
Date: Mon, 09 Oct 2023 19:52:00 +0000
Message-ID: <230973.rc1350738352@nixpkgs.nixlore.dev>
In-Reply-To: <230973.patch.160ce95e7568@nixpkgs.nixlore.dev>
References: <230973@nixpkgs.nixlore.dev> <230973.patch.160ce95e7568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230973#discussion_r1350738352
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/oscilloscope-terminal/default.nix b/pkgs/applications/terminal-emulators/oscilloscope-terminal/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    substituteInPlace main.hpp --replace "HEIGHT  24" "HEIGHT  ${toString HEIGHT}"
> +    substituteInPlace main.hpp --replace "BLOCKSFRAME 4" "BLOCKSFRAME ${toString BLOCKSFRAME}"
> +    substituteInPlace main.hpp --replace "BLOCK_SIZE  2048" "BLOCK_SIZE  ${toString BLOCK_SIZE}"
> +    substituteInPlace main.hpp --replace "SAMP_RATE   192000" "SAMP_RATE   ${toString SAMP_RATE}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Turns your oscilloscope (+sound card) into a Linux terminal emulator";

Super cool package!
