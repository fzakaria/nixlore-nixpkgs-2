From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sharing: init at 1.2.2
Date: Sun, 08 Jan 2023 14:03:06 +0000
Message-ID: <209632.rc1064148254@nixpkgs.nixlore.dev>
In-Reply-To: <209632.patch.2706f704fded@nixpkgs.nixlore.dev>
References: <209632@nixpkgs.nixlore.dev> <209632.patch.2706f704fded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209632#discussion_r1064148254
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sharing/default.nix b/pkgs/servers/sharing/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  NODE_OPTIONS = "--openssl-legacy-provider";
> +
> +  meta = with lib; {
> +    description = "Sharing is a command-line tool to share directories and files from the CLI to iOS and Android devices without the need of an extra client app.";
> +    homepage = "https://github.com/parvardegr/sharing";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ Seven-Y-Q-Guo ];

The maintainers list is for maintainers of the package, not the maintainers of the project. Please add yourself as a maintainer according to [this](https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers).
