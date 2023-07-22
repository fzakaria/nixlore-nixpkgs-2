From: "atalii" <atalii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alire: init at 1.2.2
Date: Sat, 22 Jul 2023 02:40:33 +0000
Message-ID: <244743.rc1271225319@nixpkgs.nixlore.dev>
In-Reply-To: <244743.rc1271217945@nixpkgs.nixlore.dev>
References: <244743@nixpkgs.nixlore.dev> <244743.rc1271217945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244743#discussion_r1271225319
X-GitHub-Login: atalii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/alire/default.nix b/pkgs/development/tools/build-managers/alire/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    mkdir -p $out
> +    cp -r ./bin $out
> +  '';
> +
> +  meta = with lib; {
> +    description = "A catalog of ready-to-use Ada/SPARK libraries plus a command-line tool (alr) to obtain, build, and incorporate the minto your own projects";
> +    homepage = "https://alire.ada.dev";
> +    license = licenses.gpl3;

Of course: 74f1ae7d1f268ad1ff0fc3a6e252b03099121d49.
