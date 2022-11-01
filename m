From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vsce: init at 2.14.0
Date: Tue, 01 Nov 2022 12:07:30 +0000
Message-ID: <197299.rc1010356342@nixpkgs.nixlore.dev>
In-Reply-To: <197299.rc1010334662@nixpkgs.nixlore.dev>
References: <197299@nixpkgs.nixlore.dev> <197299.rc1010334662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197299#discussion_r1010356342
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vsce/default.nix b/pkgs/development/tools/vsce/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    package = vsce;
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/microsoft/vscode-vsce";
> +    description = "Visual Studio Code Extension Manager";
> +    maintainers = with maintainers; [ aaronjheng ];
> +    license = licenses.mit;

Default to Node.js' platforms.
