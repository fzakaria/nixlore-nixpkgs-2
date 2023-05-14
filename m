From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prettierd: init at 0.23.3
Date: Sun, 14 May 2023 13:29:46 +0000
Message-ID: <231712.rc1193147990@nixpkgs.nixlore.dev>
In-Reply-To: <231712.patch.bff93b355595@nixpkgs.nixlore.dev>
References: <231712@nixpkgs.nixlore.dev> <231712.patch.bff93b355595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231712#discussion_r1193147990
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/prettierd/default.nix b/pkgs/development/tools/prettierd/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  distPhase = "true";
> +
> +  meta = with lib; {
> +    mainProgram = "prettier";
> +    description = "prettier, as a daemon, for improved formatting speed.";
> +    homepage = "https://github.com/fsouza/prettierd";
> +    license = licenses.isc;
> +    maintainers = with maintainers; [notashelf n3oney];

Looks like notashelf does not exists
