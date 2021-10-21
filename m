From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password: 1.11.2 -> 1.12.2
Date: Thu, 21 Oct 2021 13:37:05 +0000
Message-ID: <141651.rc733685879@nixpkgs.nixlore.dev>
In-Reply-To: <141651.patch.a76b8b330b13@nixpkgs.nixlore.dev>
References: <141651@nixpkgs.nixlore.dev> <141651.patch.a76b8b330b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141651#discussion_r733685879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
> @@ -2,24 +2,27 @@
> [...]
> +            "x86_64-linux" = "https://cache.agilebits.com/dist/1P/op/pkg/v${version}/op_linux_amd64_v${version}.zip";
> +            "aarch64-linux" = "https://cache.agilebits.com/dist/1P/op/pkg/v${version}/op_linux_arm_v${version}.zip";
> +          }.${stdenv.hostPlatform.system};
> +          sha256 = {
> +            "i686-linux" = "tCm/vDBASPN9FBSVRJ6BrFc7hdtZWPEAgvokJhjazPg=";
> +            "x86_64-linux" = "3VkVMuTAfeEowkguJi2fd1kG7GwO1VN5GBPgNaH3Zv4=";
> +            "aarch64-linux" = "vWoA/0ZfdwVniHmxC4nH1QIc6bjdb00+SwlkIWc9BPs=";
> +          }.${stdenv.hostPlatform.system};

Missing or throw.
