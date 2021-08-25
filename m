From: "stackshadow" <stackshadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: init code-server-module
Date: Wed, 25 Aug 2021 15:36:51 +0000
Message-ID: <135601.rc695875125@nixpkgs.nixlore.dev>
In-Reply-To: <135601.rc695246906@nixpkgs.nixlore.dev>
References: <135601@nixpkgs.nixlore.dev> <135601.rc695246906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135601#discussion_r695875125
X-GitHub-Login: stackshadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server-bin/default.nix b/pkgs/servers/code-server-bin/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    ${rsync}/bin/rsync -av ./ $out
> +    rm $out/lib/node
> +    ln -fs ${pkgs.nodejs}/bin/node $out/lib/node
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "Run VS Code on any machine anywhere and access it in the browser.";

Which formatter do you use ? I use nixfmt to format my *.nix files, i just wondering why nixfmt do an newline here :thinking:
