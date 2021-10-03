From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgpu: init at 0.10.0
Date: Sun, 03 Oct 2021 23:09:14 +0000
Message-ID: <140419.rc720938124@nixpkgs.nixlore.dev>
In-Reply-To: <140419.rc720916459@nixpkgs.nixlore.dev>
References: <140419@nixpkgs.nixlore.dev> <140419.rc720916459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140419#discussion_r720938124
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/wgpu/default.nix b/pkgs/tools/graphics/wgpu/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "wgpu";
> +  version = "0.10.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "gfx-rs";
> +    repo = pname;
> +    rev = "9da5c1d3a026c275feb57606b8c8d61f82b43386";
> +    sha256 = "sha256-DcIMP06tlMxI16jqpKqei32FY8h7z41Nvygap2MQC8A=";

Unfortunately upstream doesn't use git tags, so we need to use the commit id here. I already [asked them to tag their releases](https://github.com/gfx-rs/wgpu/issues/1638#issuecomment-933026031).
