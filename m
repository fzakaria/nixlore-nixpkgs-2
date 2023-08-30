From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yx: init at 1.0.0
Date: Wed, 30 Aug 2023 16:24:52 +0000
Message-ID: <252375.rc1310533743@nixpkgs.nixlore.dev>
In-Reply-To: <252375.rc1310524107@nixpkgs.nixlore.dev>
References: <252375@nixpkgs.nixlore.dev> <252375.rc1310524107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252375#discussion_r1310533743
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/yx/default.nix b/pkgs/tools/text/yx/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  makeFlags = [
> +    "PREFIX=${placeholder "out"}"
> +  ];
> +
> +  strictDeps = true;
> +
> +  buildInputs = [ libyaml ];
> +

done
