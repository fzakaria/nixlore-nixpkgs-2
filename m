From: "software-artificer" <software-artificer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Systemd optional deps
Date: Mon, 03 Apr 2023 00:26:38 +0000
Message-ID: <217249.rc1155402074@nixpkgs.nixlore.dev>
In-Reply-To: <217249.rc1112701246@nixpkgs.nixlore.dev>
References: <217249@nixpkgs.nixlore.dev> <217249.rc1112701246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217249#discussion_r1155402074
X-GitHub-Login: software-artificer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26702,14 +26704,17 @@ with pkgs;
>      withHomed = false;
>      withHwdb = false;
>      withImportd = false;
> +    withKmod = false;

@lheckemann thanks for the information. I will drop a PR later to but it back on. Do we have any tests covering mobile-nixos use case?
