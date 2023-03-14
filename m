From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darktile: 0.0.10 -> 0.0.11
Date: Tue, 14 Mar 2023 08:36:01 +0000
Message-ID: <221013.rc1135179348@nixpkgs.nixlore.dev>
In-Reply-To: <221013.patch.a30b31a93e5b@nixpkgs.nixlore.dev>
References: <221013@nixpkgs.nixlore.dev> <221013.patch.a30b31a93e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221013#discussion_r1135179348
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/darktile/default.nix b/pkgs/applications/terminal-emulators/darktile/default.nix
> @@ -60,6 +60,6 @@ stdenv.mkDerivation rec {
>      downloadPage = "https://github.com/liamg/darktile/releases";
>      changelog = "https://github.com/liamg/darktile/releases/tag/v${version}";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ flexagoon ];
> +    maintainers = with maintainers; [ sogreatandpowerfull ];

@flexagoon can you change it to `sogreatandpowerful`
