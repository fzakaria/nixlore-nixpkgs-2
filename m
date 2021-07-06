From: "psibi" <psibi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tfswitch: init at 0.12.1119
Date: Tue, 06 Jul 2021 05:16:43 +0000
Message-ID: <129346.rc664241395@nixpkgs.nixlore.dev>
In-Reply-To: <129346.rc664079863@nixpkgs.nixlore.dev>
References: <129346@nixpkgs.nixlore.dev> <129346.rc664079863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129346#discussion_r664241395
X-GitHub-Login: psibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tfswitch/default.nix b/pkgs/applications/networking/cluster/tfswitch/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  postInstall = ''
> +    # The binary is named tfswitch
> +    mv $out/bin/terraform-switcher $out/bin/tfswitch
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "A command line tool to switch between different versions of terraform";

@SuperSandro2000 Addressed this and other comments. Thank you!
