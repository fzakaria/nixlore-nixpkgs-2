From: "messemar" <messemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs: add ASIX ax99100 out of tree kernel module
Date: Wed, 22 Jun 2022 09:14:19 +0000
Message-ID: <178547.rc903492328@nixpkgs.nixlore.dev>
In-Reply-To: <178547.rc903490340@nixpkgs.nixlore.dev>
References: <178547@nixpkgs.nixlore.dev> <178547.rc903490340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178547#discussion_r903492328
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ax99100/default.nix b/pkgs/os-specific/linux/ax99100/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "ASIX AX99100 Serial and Parralel Port driver";
> +    homepage = "https://www.asix.com.tw/en/product/Interface/PCIe_Bridge/AX99100";
> +    # According to the source code in the tarball, the license is gpl2.
> +    license = lib.licenses.gpl2;
> +    platform = lib.platforms.linux;

Thanks!
