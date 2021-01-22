From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99
Date: Fri, 22 Jan 2021 14:02:13 +0000
Message-ID: <110473.rc562650673@nixpkgs.nixlore.dev>
In-Reply-To: <110473.rc562636878@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev> <110473.rc562636878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473#discussion_r562650673
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/toolbox/default.nix b/pkgs/applications/virtualization/toolbox/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    sha256 = "CKjndWXDLxQ5epco/+TwRFxftbeMhYp/7NOWglF6EL8=";
> +  };
> +  modRoot = "src";
> +
> +  patches = [
> +    ./toolbox_paths.patch
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/containers/toolbox/pull/675.patch";

Nvm, just remembered. Updating now
