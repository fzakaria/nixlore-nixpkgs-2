From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] matrix-commander: init at unstable-2021-04-18
Date: Thu, 29 Apr 2021 18:38:56 +0000
Message-ID: <119895.rc623300462@nixpkgs.nixlore.dev>
In-Reply-To: <119895.rc621192778@nixpkgs.nixlore.dev>
References: <119895@nixpkgs.nixlore.dev> <119895.rc621192778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119895#discussion_r623300462
X-GitHub-Login: Mindavi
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

I think keeping it gpl3 for now and adding a link to the issue is the best way to handle this. Then it's easy to change in the future if / when an answer comes.
