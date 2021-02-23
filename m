From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trafficserver: init at 9.0.0
Date: Tue, 23 Feb 2021 10:57:42 +0000
Message-ID: <114090.rc580941182@nixpkgs.nixlore.dev>
In-Reply-To: <114090.patch.c24218cdeb97@nixpkgs.nixlore.dev>
References: <114090@nixpkgs.nixlore.dev> <114090.patch.c24218cdeb97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114090#discussion_r580941182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/trafficserver/default.nix b/pkgs/servers/trafficserver/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  stripDebugList = [ "lib" "modules" "bin" ];
> +
> +  postInstall = ''
> +    make install
> +    mv $out /

What is this?
