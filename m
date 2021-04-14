From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add podgrab package and module
Date: Wed, 14 Apr 2021 17:41:59 +0000
Message-ID: <119443.rc613449795@nixpkgs.nixlore.dev>
In-Reply-To: <119443.rc613447267@nixpkgs.nixlore.dev>
References: <119443@nixpkgs.nixlore.dev> <119443.rc613447267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119443#discussion_r613449795
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/podgrab/default.nix b/pkgs/servers/misc/podgrab/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    ln -s -r "$src/webassets" "$out/share/"
> +  '';
> +
> +  meta = with lib; {
> +    description = "A self-hosted podcast manager to download episodes as soon as they become live";
> +    homepage = "https://github.com/akhilrex/podgrab";
> +    license = licenses.gpl3;
> +    platforms = platforms.unix;

Ah great, I didn't know about that.

Regarding the license, I'm not sure whether it is gpl3+ or not, I assume it should be mentioned in the license file?
