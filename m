From: "MatthiasBenaets" <MatthiasBenaets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new-lg4ff: init at 0.3.3
Date: Sun, 29 May 2022 08:32:47 +0000
Message-ID: <174956.rc884233203@nixpkgs.nixlore.dev>
In-Reply-To: <174956.rc884145957@nixpkgs.nixlore.dev>
References: <174956@nixpkgs.nixlore.dev> <174956.rc884145957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174956#discussion_r884233203
X-GitHub-Login: MatthiasBenaets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/new-lg4ff.nix b/nixos/modules/hardware/new-lg4ff.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +with lib;
> +
> +let
> +  cfg = config.hardware.new-lg4ff;
> +in {
> +  options.hardware.new-lg4ff = {
> +    enable = mkEnableOption "new-lg4ff";

Well, the module is needed for it to "just work" as a package without any options. Otherwise, user will have to set the boot options manually as I mentioned in the initial commit. I'm pleased with the current implementation but if you insist on the removal, I don't mind changing it again.
