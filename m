From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.ihatemoney: 4.2 -> 5.1.1
Date: Sun, 24 Oct 2021 14:20:53 +0000
Message-ID: <142743.rc735125949@nixpkgs.nixlore.dev>
In-Reply-To: <142743.patch.076ffa9cf073@nixpkgs.nixlore.dev>
References: <142743@nixpkgs.nixlore.dev> <142743.patch.076ffa9cf073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142743#discussion_r735125949
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-talisman/default.nix b/pkgs/development/python-modules/flask-talisman/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  nativeBuildInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "HTTP security headers for Flask";
> +    homepage = "https://github.com/wntrblm/flask-talisman";
> +    license = licenses.asl20;

Missing maintainer
