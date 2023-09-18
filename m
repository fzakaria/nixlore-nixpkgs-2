From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openobserve: init at 0.6.0
Date: Mon, 18 Sep 2023 09:17:37 +0000
Message-ID: <232891.rc1328451064@nixpkgs.nixlore.dev>
In-Reply-To: <232891.patch.4a0c1e602304@nixpkgs.nixlore.dev>
References: <232891@nixpkgs.nixlore.dev> <232891.patch.4a0c1e602304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232891#discussion_r1328451064
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/openobserve/default.nix b/pkgs/servers/search/openobserve/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A cloud native observability platform built specifically for logs, metrics, traces and analytics designed to work at petabyte scale";
> +    license = licenses.asl20;
> +    homepage = "https://openobserve.ai";
> +    changelog = "https://github.com/openobserve/openobserve/releases";
> +    maintainers = with maintainers; [ dit7ya ];
> +    mainProgram = "openobserve"; #TODO

you can remove the todo here.
