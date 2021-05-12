From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jiq: init at 0.7.1
Date: Wed, 12 May 2021 16:30:59 +0000
Message-ID: <122732.rc631209486@nixpkgs.nixlore.dev>
In-Reply-To: <122732.rc631203269@nixpkgs.nixlore.dev>
References: <122732@nixpkgs.nixlore.dev> <122732.rc631203269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122732#discussion_r631209486
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/jiq/default.nix b/pkgs/development/tools/misc/jiq/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    wrapProgram $out/bin/jiq \
> +      --prefix PATH : ${lib.makeBinPath [ jq ]}
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/fiatjaf/jiq";
> +    license = licenses.mit;
> +    description = "jid on jq - interactive JSON query tool using jq expressions";

Why? It explains that it's a combination of `jid` using `jq`, hence the name `jiq`.
