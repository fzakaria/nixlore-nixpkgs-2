From: "jamal" <jamal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gp-saml-gui: init at c557c32
Date: Tue, 24 Nov 2020 02:24:55 +0000
Message-ID: <103244.rc529151158@nixpkgs.nixlore.dev>
In-Reply-To: <103244.rc529011559@nixpkgs.nixlore.dev>
References: <103244@nixpkgs.nixlore.dev> <103244.rc529011559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103244#discussion_r529151158
X-GitHub-Login: jamal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gp-saml-gui/default.nix b/pkgs/tools/networking/gp-saml-gui/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  buildInputs = [ gtk3 glib-networking ];
> +
> +  propagatedBuildInputs = with python3Packages; [ requests pygobject3 ];
> +
> +  meta = with lib; {
> +    description = "A tool to authenticate to GlobalProtect VPN which uses SAML for authentication";
> +    license = licenses.gpl3Only;
> +    homepage = "https://github.com/dlenski/gp-saml-gui";

I didn't know what to put here. I'm not sure if I can maintain this long-term. In such scenario, would it be worth it to cancel the PR?
