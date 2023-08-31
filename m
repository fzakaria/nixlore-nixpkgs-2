From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitui: 0.23.0 -> 0.24.1
Date: Thu, 31 Aug 2023 06:32:58 +0000
Message-ID: <252496.rc1311155339@nixpkgs.nixlore.dev>
In-Reply-To: <252496.patch.7732a57c8704@nixpkgs.nixlore.dev>
References: <252496@nixpkgs.nixlore.dev> <252496.patch.7732a57c8704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252496#discussion_r1311155339
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitui/default.nix b/pkgs/applications/version-management/gitui/default.nix
> @@ -37,11 +37,19 @@ rustPlatform.buildRustPackage rec {
> [...]
>      description = "Blazing fast terminal-ui for Git written in Rust";
>      homepage = "https://github.com/extrawurst/gitui";
>      changelog = "https://github.com/extrawurst/gitui/blob/${version}/CHANGELOG.md";
> +    mainProgram = "gitui";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ Br1ght0ne yanganto ];
> +    maintainers = with maintainers; [ Br1ght0ne yanganto mfrw ];
>    };

Can you put this change in a dedicated commit please?
