From: "seb314" <seb314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] matrix-commander: init at unstable-2021-04-18
Date: Thu, 29 Apr 2021 21:00:07 +0000
Message-ID: <119895.rc623394536@nixpkgs.nixlore.dev>
In-Reply-To: <119895.rc621192778@nixpkgs.nixlore.dev>
References: <119895@nixpkgs.nixlore.dev> <119895.rc621192778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119895#discussion_r623394536
X-GitHub-Login: seb314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix b/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    cp $src/matrix-commander.py $out/bin/matrix-commander
> +    chmod +x $out/bin/matrix-commander
> +  '';
> +
> +  meta = with lib; {
> +    description = "Simple but convenient CLI-based Matrix client app for sending and receiving";
> +    homepage = "https://github.com/8go/matrix-commander";
> +    license = licenses.gpl3;

ok, added a note in [1331ee3](https://github.com/NixOS/nixpkgs/pull/119895/commits/1331ee3fae7930840714173a3bdec79a528ec54b)
