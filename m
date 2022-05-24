From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkdisplayinfo: init at 0.1
Date: Tue, 24 May 2022 17:52:12 +0000
Message-ID: <173947.rc880798823@nixpkgs.nixlore.dev>
In-Reply-To: <173947.rc880783240@nixpkgs.nixlore.dev>
References: <173947@nixpkgs.nixlore.dev> <173947.rc880783240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173947#discussion_r880798823
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vkdisplayinfo/default.nix b/pkgs/tools/graphics/vkdisplayinfo/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, ninja
> +, vulkan-loader
> +, vulkan-headers
> +, fetchFromGitHub
> +}:
> +stdenv.mkDerivation {
> +  pname = "vkdisplayinfo";
> +  version = "0.pre+date=2021-07-04";

Is this needed? I used the format from RFC 0107
