From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wolfram-engine: init at 13.0.1
Date: Mon, 11 Apr 2022 09:49:55 +0000
Message-ID: <166909.rc847145462@nixpkgs.nixlore.dev>
In-Reply-To: <166909.rc842760403@nixpkgs.nixlore.dev>
References: <166909@nixpkgs.nixlore.dev> <166909.rc842760403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166909#discussion_r847145462
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/wolfram-engine/default.nix b/pkgs/applications/science/math/wolfram-engine/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +  dontBuild = true;
> +
> +  # This is primarily an IO bound build; there's little benefit to building remotely.
> +  preferLocalBuild = true;
> +
> +  # all binaries are already stripped
> +  dontStrip = true;
> +

OK. I'll update it.
