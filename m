From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: init at 0.9.2
Date: Fri, 02 Jun 2023 19:25:45 +0000
Message-ID: <234977.rc1214743505@nixpkgs.nixlore.dev>
In-Reply-To: <234977.patch.2bfb44c66d4c@nixpkgs.nixlore.dev>
References: <234977@nixpkgs.nixlore.dev> <234977.patch.2bfb44c66d4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234977#discussion_r1214743505
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/livebook/default.nix b/pkgs/servers/web-apps/livebook/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  src = fetchFromGitHub {
> +    owner = "livebook-dev";
> +    repo = "livebook";
> +    rev = "v${version}";
> +    sha256 = "khC3gtRvywgAY6qHslZgAV3kmziJgKhdCB8CDg/HkIU=";

use `hash` instead of `sha256`
