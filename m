From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gaphor: init at 2.6.5
Date: Mon, 01 Nov 2021 00:45:04 +0000
Message-ID: <142708.rc739902172@nixpkgs.nixlore.dev>
In-Reply-To: <142708.rc739880137@nixpkgs.nixlore.dev>
References: <142708@nixpkgs.nixlore.dev> <142708.rc739880137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142708#discussion_r739902172
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gaphas/default.nix b/pkgs/development/python-modules/gaphas/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = with python3.pkgs; [
> +    poetry-core
> +  ];
> +
> +  buildInputs = [ gobject-introspection gtk3 ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [

Done
