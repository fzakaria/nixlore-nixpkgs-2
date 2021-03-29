From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] md2gemini: init at 1.8.1
Date: Mon, 29 Mar 2021 07:57:27 +0000
Message-ID: <117917.rc603083571@nixpkgs.nixlore.dev>
In-Reply-To: <117917.patch.2b4ef94228eb@nixpkgs.nixlore.dev>
References: <117917@nixpkgs.nixlore.dev> <117917.patch.2b4ef94228eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117917#discussion_r603083571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cjkwrap/default.nix b/pkgs/development/python-modules/cjkwrap/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1b603sg6c2gv9vmlxwr6r1qvhadqk3qp6vifmijris504zjx5ix2";
> +  };
> +
> +  meta = with lib; {
> +    description = "A library for wrapping and filling CJK text";
> +    homepage = "https://f.gallai.re/cjkwrap";
> +    license = licenses.lgpl3Plus;

Missing maintainer.
