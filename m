From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-cli: init at 0.5.0
Date: Sat, 29 Apr 2023 10:22:37 +0000
Message-ID: <228406.rc1181037260@nixpkgs.nixlore.dev>
In-Reply-To: <228406.patch.99f5960dbf89@nixpkgs.nixlore.dev>
References: <228406@nixpkgs.nixlore.dev> <228406.patch.99f5960dbf89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228406#discussion_r1181037260
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obs-cli/default.nix b/pkgs/applications/misc/obs-cli/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "OBS-cli is a command-line remote control for OBS";
> +    homepage = "https://github.com/muesli/obs-cli";
> +    changelog = "https://github.com/muesli/obs-cli/releases/tag/v${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ flexiondotorg ];
> +    platforms = platforms.linux;

This package should also work on Darwin.
