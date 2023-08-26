From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: add meta.mainProgram
Date: Sat, 26 Aug 2023 00:52:48 +0000
Message-ID: <251487.rc1306271513@nixpkgs.nixlore.dev>
In-Reply-To: <251487.patch.07e74ed13a33@nixpkgs.nixlore.dev>
References: <251487@nixpkgs.nixlore.dev> <251487.patch.07e74ed13a33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251487#discussion_r1306271513
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/alacritty/default.nix b/pkgs/applications/terminal-emulators/alacritty/default.nix
> @@ -129,11 +129,12 @@ rustPlatform.buildRustPackage rec {
>    passthru.tests.test = nixosTests.terminal-emulators.alacritty;
>  
>    meta = with lib; {
> +    changelog = "https://github.com/alacritty/alacritty/blob/v${version}/CHANGELOG.md";

Moving this line isn't really relevant to the change specified. Would you mind reverting it to clean up the diff?
