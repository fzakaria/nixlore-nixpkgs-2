From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notes: init at 2.2.0
Date: Mon, 31 Jul 2023 19:17:39 +0000
Message-ID: <223554.rc1279765228@nixpkgs.nixlore.dev>
In-Reply-To: <223554.rc1151971060@nixpkgs.nixlore.dev>
References: <223554@nixpkgs.nixlore.dev> <223554.rc1151971060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223554#discussion_r1279765228
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/notes/default.nix b/pkgs/applications/office/notes/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "notes";
> +  version = "2.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "nuttyartist";
> +    repo = "notes";
> +    fetchSubmodules = true;

I'm trying to package `qautostart`, but I'm unable to compile it yet... I'm going to dedicate one hour and I'll keep you up to date of any findings.
