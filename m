From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realmd: init at 0.17.0
Date: Wed, 30 Jun 2021 00:06:43 +0000
Message-ID: <128464.rc661041575@nixpkgs.nixlore.dev>
In-Reply-To: <128464.patch.2fa36747513a@nixpkgs.nixlore.dev>
References: <128464@nixpkgs.nixlore.dev> <128464.patch.2fa36747513a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128464#discussion_r661041575
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/realmd/default.nix b/pkgs/os-specific/linux/realmd/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    sed -i '/INSTALL_PROGRAM.\+localstatedir/d' service/Makefile.am
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://gitlab.freedesktop.org/realmd/realmd";
> +    description = "Service + helpers for configuring Kerberos, AD-membership and other online identities";
> +    platforms = platforms.linux;
> +    license = licenses.lgpl21;

Do you know if the license is lgpl21Only or lgpl21Plus?
