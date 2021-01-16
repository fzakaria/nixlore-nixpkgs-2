From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] btnx: init at 2019-07-11
Date: Sat, 16 Jan 2021 18:02:53 +0000
Message-ID: <109554.rc558986736@nixpkgs.nixlore.dev>
In-Reply-To: <109554.rc558984946@nixpkgs.nixlore.dev>
References: <109554@nixpkgs.nixlore.dev> <109554.rc558984946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109554#discussion_r558986736
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/btnx/default.nix b/pkgs/tools/inputmethods/btnx/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ libdaemon ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/cdobrich/btnx";
> +    description = "Daemon that sniffs events from the mouse event handler";
> +    license = licenses.gpl2;

gpl2Only. Performed the change on the next commit.
