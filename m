From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/antennas: add service
Date: Sun, 26 Sep 2021 20:49:04 +0000
Message-ID: <139286.rc716259568@nixpkgs.nixlore.dev>
In-Reply-To: <139286.rc715975710@nixpkgs.nixlore.dev>
References: <139286@nixpkgs.nixlore.dev> <139286.rc715975710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139286#discussion_r716259568
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/antennas.nix b/nixos/modules/services/networking/antennas.nix
> @@ -0,0 +1,80 @@
> [...]
> +      description = "Antennas HDHomeRun emulator for Tvheadend. ";
> +      wantedBy    = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +         ExecStart    = "${pkgs.antennas}/bin/antennas";
> +
> +        # Config
> +        Environment = [

@aanderse I updated the PR according to your suggestion
