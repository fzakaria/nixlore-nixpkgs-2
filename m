From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomacro: init at 2.7
Date: Sun, 31 Jan 2021 13:51:57 +0000
Message-ID: <111405.rc567429634@nixpkgs.nixlore.dev>
In-Reply-To: <111405.rc567385919@nixpkgs.nixlore.dev>
References: <111405@nixpkgs.nixlore.dev> <111405.rc567385919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111405#discussion_r567429634
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomacro/default.nix b/pkgs/development/tools/gomacro/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "gomacro";
> +  version = "2.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "cosmos72";
> +    repo = "gomacro";

Actually I don't think this should be done everywhere. It makes it harder to open the github page when you try to find the download.
