From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatfiles: init at 2020-06-16
Date: Tue, 16 Jun 2020 09:31:44 +0000
Message-ID: <90583.rc440716336@nixpkgs.nixlore.dev>
In-Reply-To: <90583.patch.25559f601b85@nixpkgs.nixlore.dev>
References: <90583@nixpkgs.nixlore.dev> <90583.patch.25559f601b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90583#discussion_r440716336
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/whatfiles/default.nix b/pkgs/tools/misc/whatfiles/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  installPhase = ''
> +    install -Dm755 bin/whatfiles $out/bin/whatfiles
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Log what files are accessed by any Linux process";
> +    homepage = "https://gitlab.com/spieglt/whatfiles";

404
