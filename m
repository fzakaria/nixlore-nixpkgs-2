From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/textext: init at 1.8.1
Date: Tue, 06 Jul 2021 14:23:52 +0000
Message-ID: <121711.rc664603611@nixpkgs.nixlore.dev>
In-Reply-To: <121711.patch.2c18352f1e7e@nixpkgs.nixlore.dev>
References: <121711@nixpkgs.nixlore.dev> <121711.patch.2c18352f1e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121711#discussion_r664603611
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/textext/default.nix b/pkgs/applications/graphics/inkscape/extensions/textext/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "textext";
> +  version = "1.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "textext";
> +    repo = "textext";
> +    rev = "1.3.1";

This should be `rev = version`.

BTW, 1.4.0 has been released since.
