From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvscode-server: init at 1.62.0
Date: Mon, 08 Nov 2021 03:08:52 +0000
Message-ID: <145012.rc744378572@nixpkgs.nixlore.dev>
In-Reply-To: <145012.patch.7ff8f9ab3660@nixpkgs.nixlore.dev>
References: <145012@nixpkgs.nixlore.dev> <145012.patch.7ff8f9ab3660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145012#discussion_r744378572
X-GitHub-Login: ghuntley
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

✅ Happy to help with maintenance, thanks for fixing the solution to esbuild post install scripts.
