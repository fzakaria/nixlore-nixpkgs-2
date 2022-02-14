From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman-tui: init at 0.1.0
Date: Mon, 14 Feb 2022 16:37:34 +0000
Message-ID: <159993.rc806030178@nixpkgs.nixlore.dev>
In-Reply-To: <159993.patch.7c08af790f6b@nixpkgs.nixlore.dev>
References: <159993@nixpkgs.nixlore.dev> <159993.patch.7c08af790f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159993#discussion_r806030178
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman-tui/default.nix b/pkgs/applications/virtualization/podman-tui/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/containers/podman-tui";
> +    description = "Podman Terminal UI";
> +    license = licenses.asl20;
> +    maintainers = teams.podman.members;

@aaronjheng do you wanna add yourself here or to the Podman maintainers?
