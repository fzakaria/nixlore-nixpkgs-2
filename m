From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Thu, 18 Mar 2021 23:08:41 +0000
Message-ID: <116074.rc597301047@nixpkgs.nixlore.dev>
In-Reply-To: <116074.patch.1d3715d375f5@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev> <116074.patch.1d3715d375f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#discussion_r597301047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/mail_receiver/default.nix b/pkgs/servers/web-apps/discourse/mail_receiver/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +    cp -r receive-mail discourse-smtp-fast-rejection $out/bin/
> +    cp -r lib $out/
> +
> +    wrapProgram $out/bin/receive-mail --set RUBYLIB $out/lib
> +    wrapProgram $out/bin/discourse-smtp-fast-rejection --set RUBYLIB $out/lib
> +  '';
> +}

Missing meta.
