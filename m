From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkosi: init at 15.2-pre
Date: Sat, 19 Aug 2023 08:38:33 +0000
Message-ID: <249564.rc1299157069@nixpkgs.nixlore.dev>
In-Reply-To: <249564.patch.f008df386354@nixpkgs.nixlore.dev>
References: <249564@nixpkgs.nixlore.dev> <249564.patch.f008df386354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249564#discussion_r1299157069
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/mkosi/default.nix b/pkgs/tools/virtualization/mkosi/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  checkInputs = [
> +    python3.pkgs.pytestCheckHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "Build legacy-free OS images";
> +    homepage = "https://github.com/systemd/mkosi";
> +    license = licenses.lgpl21;

This license is [deprecated](https://github.com/NixOS/nixpkgs/blob/master/lib/licenses.nix#L1177), please choose a valid one
