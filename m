From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darktile: init at 0.0.10
Date: Wed, 01 Sep 2021 01:45:28 +0000
Message-ID: <136326.rc699783453@nixpkgs.nixlore.dev>
In-Reply-To: <136326.patch.dead56b7f1d9@nixpkgs.nixlore.dev>
References: <136326@nixpkgs.nixlore.dev> <136326.patch.dead56b7f1d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136326#discussion_r699783453
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/darktile/default.nix b/pkgs/applications/terminal-emulators/darktile/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A GPU rendered terminal emulator designed for tiling window managers";
> +    homepage = "https://github.com/liamg/darktile";
> +    downloadPage = "https://github.com/liamg/darktile/releases";
> +    changelog = "https://github.com/liamg/darktile/releases/tag/v${version}";
> +    license = license.mit;
> +    maintainers = with maintainers; [ flexagoon ];

You should add yourself to [`maintainers/maintainer-list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix) with a separate commit `maintainers: add flexagoon`.
