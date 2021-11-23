From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bwbasic: init at 3.20
Date: Tue, 23 Nov 2021 00:12:53 +0000
Message-ID: <146963.rc754726037@nixpkgs.nixlore.dev>
In-Reply-To: <146963.rc754269350@nixpkgs.nixlore.dev>
References: <146963@nixpkgs.nixlore.dev> <146963.rc754269350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146963#discussion_r754726037
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bwbasic/default.nix b/pkgs/development/interpreters/bwbasic/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ dos2unix ];
> +
> +  postPatch = ''
> +    dos2unix configure
> +    patchShebangs configure
> +    chmod 700 configure

Not my usual style, but yeah, it does seem clearer here. Done.
