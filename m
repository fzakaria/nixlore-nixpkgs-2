From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enum4linux-ng: init at 1.0.0
Date: Mon, 18 Jan 2021 08:51:52 +0000
Message-ID: <109091.rc559401596@nixpkgs.nixlore.dev>
In-Reply-To: <109091.rc556800848@nixpkgs.nixlore.dev>
References: <109091@nixpkgs.nixlore.dev> <109091.rc556800848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109091#discussion_r559401596
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/enum4linux-ng/default.nix b/pkgs/tools/security/enum4linux-ng/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, pyyaml
> +, samba
> +}:
> +
> +buildPythonApplication rec {
> +  pname = "enum4linux-ng";
> +  # https://github.com/cddmp/enum4linux-ng/issues/12
> +  version = "20210112-${lib.strings.substring 0 7 rev}";

Package is now at 1.0.0
