From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-cli: init at 0.0.3
Date: Mon, 06 Feb 2023 05:25:39 +0000
Message-ID: <214844.rc1096957706@nixpkgs.nixlore.dev>
In-Reply-To: <214844.patch.8f7fb664f984@nixpkgs.nixlore.dev>
References: <214844@nixpkgs.nixlore.dev> <214844.patch.8f7fb664f984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214844#discussion_r1096957706
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/rime-cli/default.nix b/pkgs/applications/office/rime-cli/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  vendorHash = null;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/puddinging/rime-cli";
> +    changelog = "https://github.com/puddinging/rime-cli/releases/tag/v${version}";
> +    description = "关于小狼毫输入法的一个小工具";

I don't know if there's a rule for that but shouldn't the description be in English?
