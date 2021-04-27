From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] matrix-commander: init at unstable-2021-04-18
Date: Tue, 27 Apr 2021 13:10:34 +0000
Message-ID: <119895.rc621192778@nixpkgs.nixlore.dev>
In-Reply-To: <119895.patch.45696ca73c8c@nixpkgs.nixlore.dev>
References: <119895@nixpkgs.nixlore.dev> <119895.patch.45696ca73c8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119895#discussion_r621192778
X-GitHub-Login: SuperSandro2000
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

gpl3Plus or gpl3Only?
