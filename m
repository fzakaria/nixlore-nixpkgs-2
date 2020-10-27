From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: 1.21.2 -> 1.22.0
Date: Tue, 27 Oct 2020 15:51:42 +0000
Message-ID: <101853.rc512812468@nixpkgs.nixlore.dev>
In-Reply-To: <101853.patch.ff9487703e1a@nixpkgs.nixlore.dev>
References: <101853@nixpkgs.nixlore.dev> <101853.patch.ff9487703e1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101853#discussion_r512812468
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
> @@ -53,6 +53,7 @@ buildPythonApplication rec {
>      typing-extensions
>      authlib
>      pyjwt
> +    hiredis

Redis integration is only used when the process is split up into multiple workers. Is that something you plan to allow for?
