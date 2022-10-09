From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 389-ds-base: 2.0.7 -> 2.3.0
Date: Sun, 09 Oct 2022 10:38:00 +0000
Message-ID: <195096.rc990770742@nixpkgs.nixlore.dev>
In-Reply-To: <195096@nixpkgs.nixlore.dev>
References: <195096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195096#discussion_r990770742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/389-directory-server/default.nix b/pkgs/servers/389-directory-server/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +    ];
> +
> +  meta = with lib; {
> +    description = "An enterprise-class LDAP server for Linux developed by Red Hat as part of the community-supported Fedora Project";
> +    homepage = "https://www.port389.org/";
> +    license = licenses.asl20;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.ners ];

Please add yourself as a maintainer by adding an alphabetically sorted entry to `maintainers/maintainer-list.nix` and commit this change into a separate commit with the message ``maintainers: add NAME`` into this PR.
