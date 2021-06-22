From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hash-identifier: init at 1.2
Date: Tue, 22 Jun 2021 17:23:35 +0000
Message-ID: <127490.rc656431247@nixpkgs.nixlore.dev>
In-Reply-To: <127490.rc655924693@nixpkgs.nixlore.dev>
References: <127490@nixpkgs.nixlore.dev> <127490.rc655924693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127490#discussion_r656431247
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hash-identifier/default.nix b/pkgs/tools/security/hash-identifier/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    mv ./hash-id.py ./hash-identifier
> +    mkdir -p $out/bin
> +    install -m775 -t $out/bin hash-identifier
> +  '';
> +
> +  meta = with lib; {
> +    description = "Software to identify the different types of hashes used to encrypt data and especially passwords.";
> +    homepage = "https://gitlab.com/kalilinux/packages/hash-identifier";

Sure.
