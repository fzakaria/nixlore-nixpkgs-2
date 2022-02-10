From: "jfchevrette" <jfchevrette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jless: init at 0.7.1
Date: Thu, 10 Feb 2022 00:43:28 +0000
Message-ID: <158834.rc803209074@nixpkgs.nixlore.dev>
In-Reply-To: <158834.rc803205537@nixpkgs.nixlore.dev>
References: <158834@nixpkgs.nixlore.dev> <158834.rc803205537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158834#discussion_r803209074
X-GitHub-Login: jfchevrette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jless/default.nix b/pkgs/development/tools/jless/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-PbX61RVbrI2kTuyXK+LhQdJDvNo3KjIQH5eBbL6iUBM=";
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A command-line pager for JSON data.";

Fixed!
