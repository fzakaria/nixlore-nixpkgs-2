From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hishtory: init at 0.208
Date: Tue, 06 Jun 2023 23:27:47 +0000
Message-ID: <235396.rc1220533471@nixpkgs.nixlore.dev>
In-Reply-To: <235396.rc1213710819@nixpkgs.nixlore.dev>
References: <235396@nixpkgs.nixlore.dev> <235396.rc1213710819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235396#discussion_r1220533471
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/hishtory/default.nix b/pkgs/shells/hishtory/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  excludedPackages = [ "backend/server" ];
> +
> +  postInstall = ''
> +    mkdir -p $out/share/hishtory
> +    cp client/lib/config.* $out/share/hishtory
> +  '';
> +
> +  doCheck = false;

I had a look into running the tests, but don't think it'll be possible without a significant amount of effort
