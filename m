From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-telegram: add new required config option
Date: Sun, 30 Oct 2022 16:36:16 +0000
Message-ID: <198579.rc1008892933@nixpkgs.nixlore.dev>
In-Reply-To: <198579.rc1008817132@nixpkgs.nixlore.dev>
References: <198579@nixpkgs.nixlore.dev> <198579.rc1008817132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198579#discussion_r1008892933
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-telegram.nix b/nixos/modules/services/matrix/mautrix-telegram.nix
> @@ -25,6 +25,7 @@ in {
>              hostname = "0.0.0.0";
>              port = 8080;
>              address = "http://localhost:${toString port}";
> +            software = "standard";

Sorry, didn't realize -- fixed.
