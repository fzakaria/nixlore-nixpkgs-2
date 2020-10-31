From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upterm: init at 0.4.6
Date: Sat, 31 Oct 2020 22:26:58 +0000
Message-ID: <102276.rc515547189@nixpkgs.nixlore.dev>
In-Reply-To: <102276.patch.c950692360fa@nixpkgs.nixlore.dev>
References: <102276@nixpkgs.nixlore.dev> <102276.patch.c950692360fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102276#discussion_r515547189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/upterm/default.nix b/pkgs/tools/misc/upterm/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +
> +  vendorSha256 = null;
> +
> +  meta = with lib; {
> +    description = "secure terminal-session sharing";
> +    homepage = "https://upterm.dev";
> +    license = licenses.asl20;

You should add you as a maintainer here.
