From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.25.0 -> 0.25.1
Date: Sun, 29 May 2022 23:50:01 +0000
Message-ID: <175243.rc884341386@nixpkgs.nixlore.dev>
In-Reply-To: <175243.patch.b22c2113df12@nixpkgs.nixlore.dev>
References: <175243@nixpkgs.nixlore.dev> <175243.patch.b22c2113df12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175243#discussion_r884341386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -78,12 +78,6 @@ buildPythonApplication rec {
>    outputs = [ "out" "terminfo" "shell_integration" ];
>  
>    patches = [
> -    # Required to get `test_ssh_env_vars` to pass.
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
