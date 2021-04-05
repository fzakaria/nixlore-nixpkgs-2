From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mousai: init at 0.3.1
Date: Mon, 05 Apr 2021 11:15:54 +0000
Message-ID: <118498.rc607039026@nixpkgs.nixlore.dev>
In-Reply-To: <118498.rc606849513@nixpkgs.nixlore.dev>
References: <118498@nixpkgs.nixlore.dev> <118498.rc606849513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118498#discussion_r607039026
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mousai/default.nix b/pkgs/applications/audio/mousai/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "mousai";
> +  version = "0.2.0";
> +  strictDeps = false;
> +  format = "other";
> +
> +  src = fetchurl {

`rev = "v${version}";` should help.
