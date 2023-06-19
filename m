From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {guacamole-server,guacamole-client}: init at 1.5.2
Date: Mon, 19 Jun 2023 16:32:02 +0000
Message-ID: <237824.rc1234266861@nixpkgs.nixlore.dev>
In-Reply-To: <237824.rc1234252269@nixpkgs.nixlore.dev>
References: <237824@nixpkgs.nixlore.dev> <237824.rc1234252269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237824#discussion_r1234266861
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/guacamole-client/default.nix b/pkgs/servers/guacamole-client/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  passthru.tests = {
> +    inherit (nixosTests) guacamole-client;
> +  };
> +
> +  meta = {
> +    description = "Clientless remote desktop gateway";
> +    homepage = "https://guacamole.apache.org/";

fixed
