From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redfang: init at 2.5
Date: Thu, 10 Jun 2021 06:36:02 +0000
Message-ID: <126371.rc648889282@nixpkgs.nixlore.dev>
In-Reply-To: <126371.patch.9c885c9091e7@nixpkgs.nixlore.dev>
References: <126371@nixpkgs.nixlore.dev> <126371.patch.9c885c9091e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126371#discussion_r648889282
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/redfang/default.nix b/pkgs/tools/networking/redfang/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  NIX_CFLAGS_COMPILE = "-Wno-format-security";
> +
> +  buildInputs = [ bluez ];
> +
> +  meta = with lib; {
> +    description = "A small proof-of-concept application to find non discoverable bluetooth devices";
> +    homepage = "https://gitlab.com/kalilinux/packages/redfang";
> +    license = licenses.unfree; # Upstream has no license

License seems to be [`GPL2`](https://gitlab.com/kalilinux/packages/redfang/-/blob/kali/master/fang.c#L7-9).
