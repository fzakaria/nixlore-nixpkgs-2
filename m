From: "dasisdormax" <dasisdormax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astc-encoder: init at 2.5
Date: Mon, 19 Apr 2021 17:58:06 +0000
Message-ID: <119018.rc616060274@nixpkgs.nixlore.dev>
In-Reply-To: <119018.rc615443979@nixpkgs.nixlore.dev>
References: <119018@nixpkgs.nixlore.dev> <119018.rc615443979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119018#discussion_r616060274
X-GitHub-Login: dasisdormax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/astc-encoder/default.nix b/pkgs/tools/graphics/astc-encoder/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  # Link binaries into environment and provide 'astcenc' link
> +  postInstall = ''
> +    mv $out/astcenc $out/bin
> +    ln -s $out/bin/astcenc-${mainBinary} $out/bin/astcenc
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://developer.arm.com/solutions/graphics";

I agree that the GitHub page would give more relevant information and documentation for anyone using the package. This page at arm.com is set as homepage in the GitHub project, but if it is not necessary to keep that I can change it.
