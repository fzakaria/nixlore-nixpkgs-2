From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-credential-gopass: init at 1.12.0
Date: Fri, 26 Feb 2021 17:11:23 +0000
Message-ID: <114457.rc583789328@nixpkgs.nixlore.dev>
In-Reply-To: <114457.patch.2700fd73aa49@nixpkgs.nixlore.dev>
References: <114457@nixpkgs.nixlore.dev> <114457.patch.2700fd73aa49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114457#discussion_r583789328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gopass/git-credential.nix b/pkgs/tools/security/gopass/git-credential.nix
> @@ -0,0 +1,42 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Manage git credentials using gopass";
> +    homepage = "https://github.com/gopasspw/git-credential-gopass";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ benneti ];
> +    platforms = platforms.unix;

platforms is set by buildGoModule and shouldn't be set here.
