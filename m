From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apache-directory-server: init at 2.0.0.AM26
Date: Fri, 07 Oct 2022 11:39:33 +0000
Message-ID: <192649.rc989992374@nixpkgs.nixlore.dev>
In-Reply-To: <192649.patch.2c5c239958bc@nixpkgs.nixlore.dev>
References: <192649@nixpkgs.nixlore.dev> <192649.patch.2c5c239958bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192649#discussion_r989992374
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/apache-directory-server/default.nix b/pkgs/servers/apache-directory-server/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "An extensible and embeddable directory server";
> +    homepage = "https://directory.apache.org/apacheds/";
> +    license = licenses.asl20;
> +    # Upstream supports macOS and Windows too.
> +    platforms = platforms.linux;

Why not set it to unix then?
