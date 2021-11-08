From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvscode-server: init at 1.62.0
Date: Mon, 08 Nov 2021 21:06:20 +0000
Message-ID: <145012.rc745092500@nixpkgs.nixlore.dev>
In-Reply-To: <145012.rc744378572@nixpkgs.nixlore.dev>
References: <145012@nixpkgs.nixlore.dev> <145012.rc744378572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145012#discussion_r745092500
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
> @@ -0,0 +1,187 @@
> [...]
> +    description = "Run VS Code on a remote server";
> +    longDescription = ''
> +      vscode-webserver is VS Code running on a remote server, accessible through the
> +      browser.
> +    '';
> +    homepage = "https://github.com/gitpod-io/openvscode-server";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ offline ghuntley ];

👍 @offlinehacker I removed you as maintainer from this new package so as not to force the effort of maintenance on you -- happy to add you back if you'd like!
