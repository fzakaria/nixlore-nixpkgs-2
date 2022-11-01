From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json-plot: init at 1.1.12
Date: Tue, 01 Nov 2022 11:55:58 +0000
Message-ID: <198923.rc1010348768@nixpkgs.nixlore.dev>
In-Reply-To: <198923.rc1010338044@nixpkgs.nixlore.dev>
References: <198923@nixpkgs.nixlore.dev> <198923.rc1010338044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198923#discussion_r1010348768
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/json-plot/default.nix b/pkgs/applications/graphics/json-plot/default.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  buildGoPackage,
> +}: let
> +  repo = "jp";

I cannot inline `repo`, as it lives inside `src`: please advise
