From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonic: init at 0.11.0
Date: Sat, 29 Aug 2020 00:09:52 +0000
Message-ID: <96569.rc479580716@nixpkgs.nixlore.dev>
In-Reply-To: <96569.rc479575645@nixpkgs.nixlore.dev>
References: <96569@nixpkgs.nixlore.dev> <96569.rc479575645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96569#discussion_r479580716
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gonic/default.nix b/pkgs/servers/gonic/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +, writers, vgo2nix }:
> +
> +assert transcodingSupport -> ffmpeg != null;
> +
> +let
> +  # update these, then run `updateScript` to update dependencies
> +  version = "0.11.0";
> +  rev = "056fb54a703ef5b5194ce112cbbdd8fb53dbb1ea";

Could you add a comment mentioning it then? Though it would be nicer to convince upstream to treat tags as immutable once created.
