From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mullvad: init at 2022.1
Date: Sat, 26 Mar 2022 18:33:06 +0000
Message-ID: <157207.rc835795365@nixpkgs.nixlore.dev>
In-Reply-To: <157207.rc832885594@nixpkgs.nixlore.dev>
References: <157207@nixpkgs.nixlore.dev> <157207.rc832885594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157207#discussion_r835795365
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad/mullvad.nix b/pkgs/applications/networking/mullvad/mullvad.nix
> @@ -0,0 +1,95 @@
> [...]
> +        mv "$out/bin/$bin" "$out/bin/mullvad-$bin"
> +      done
> +    '' +
> +    # Put distributed assets in-place -- specifically, the
> +    # bootstrap-address-cache is necessary; otherwise, the user will have to run
> +    # the `address_cache` binary and move the contents into place at
> +    # /var/cache/mullvad-vpn/api-ip-address.txt manually. It is unknown at this
> +    # time whether the `ca.crt` is also necessary.

Thanks a ton for that help :heart: With that packaged, I'll work on making it actually work :P Should be easier now that the fork is packaged...
