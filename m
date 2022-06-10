From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-sso-cli: init at 1.9.2
Date: Fri, 10 Jun 2022 00:17:34 +0000
Message-ID: <176447.rc894058641@nixpkgs.nixlore.dev>
In-Reply-To: <176447.rc893481705@nixpkgs.nixlore.dev>
References: <176447@nixpkgs.nixlore.dev> <176447.rc893481705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176447#discussion_r894058641
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/aws-sso-cli/default.nix b/pkgs/tools/admin/aws-sso-cli/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    postInstall = ''
> +      mv $out/bin/cmd $out/bin/aws-sso
> +    '';
> +
> +    meta = with lib; {
> +      homepage = "https://github.com/synfinatic/aws-sso-cli";
> +      description = "AWS SSO CLI is a secure replacement for using the aws configure sso wizard";
> +      license = licenses.gpl3;

Done.
