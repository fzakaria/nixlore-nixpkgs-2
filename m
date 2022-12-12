From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tox-node: 0.1.1 -> 0.2.0
Date: Mon, 12 Dec 2022 13:41:08 +0000
Message-ID: <205417.rc1045841099@nixpkgs.nixlore.dev>
In-Reply-To: <205417.patch.d7b2de44c31b@nixpkgs.nixlore.dev>
References: <205417@nixpkgs.nixlore.dev> <205417.patch.d7b2de44c31b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205417#discussion_r1045841099
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tox-node/default.nix b/pkgs/tools/networking/tox-node/default.nix
> @@ -1,42 +1,30 @@
> [...]
> +  passthru.updateScript = nix-update-script {
> +    attrPath = pname;
> +  };
>  
>    meta = with lib; {
>      description = "A server application to run tox node written in pure Rust";
> -    homepage = "https://github.com/tox-rs/tox-node";
> +    homepage = "https://github.com/tox-rs/tox/tox-node";

I just noticed the homepage 404 for me, maybe you mean https://github.com/tox-rs/tox?
