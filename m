From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add systemverilog plugin to yosys
Date: Fri, 19 Aug 2022 18:51:34 +0000
Message-ID: <173225.rc950482730@nixpkgs.nixlore.dev>
In-Reply-To: <173225.rc950418753@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev> <173225.rc950418753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225#discussion_r950482730
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/surelog/default.nix b/pkgs/applications/science/logic/surelog/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    rev = "15d3698ca5c7d45dd95b58c15e76131420cb001c";
> +    hash = "sha256-dfje9yZ8ZR7x1EUxDUpKNcOWKYTPwPG6T4HzudV59R4=";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config

Ah, and that should of course go to the `buildInputs`, not `nativeBuildInputs`
