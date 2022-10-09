From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 389-ds-base: 2.0.7 -> 2.3.0
Date: Sun, 09 Oct 2022 11:47:56 +0000
Message-ID: <195096.rc990778143@nixpkgs.nixlore.dev>
In-Reply-To: <195096.rc990770742@nixpkgs.nixlore.dev>
References: <195096@nixpkgs.nixlore.dev> <195096.rc990770742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195096#discussion_r990778143
X-GitHub-Login: ners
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

This was already done in [the other PR](https://github.com/NixOS/nixpkgs/pull/192649). :slightly_smiling_face:
